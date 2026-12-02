//
//  AudioGuide.swift
//  Toto ABC
//
//  Voice support so no reading is ever needed to progress.
//
//  Each line is played from a recording in `Toto ABC/Audio/` when one exists
//  (e.g. `audioTraceA.m4a`; see VOICE_SCRIPT.md for every file name). Lines that
//  aren't recorded yet fall back to the best built-in voice on the device.
//

import AVFoundation
import Observation

@Observable
final class AudioGuide {
    var isMuted = false {
        didSet { if isMuted { stop() } }
    }

    @ObservationIgnored private let synthesizer = AVSpeechSynthesizer()
    @ObservationIgnored private var player: AVAudioPlayer?
    /// Sound effects play on their own players so they never cut the voice off.
    @ObservationIgnored private var effects: [String: AVAudioPlayer] = [:]
    /// Players that were playing when the app was paused, to resume afterwards.
    @ObservationIgnored private var pausedPlayers: [AVAudioPlayer] = []
    @ObservationIgnored private lazy var fallbackVoice = AudioGuide.bestVoice()

    /// Turning the audio session on can block for a moment, so it happens off the main
    /// thread. Sounds asked for before it's ready wait for it, so playback never switches
    /// the session on from the main thread itself.
    @ObservationIgnored private let sessionSetup: Task<Void, Never>
    @ObservationIgnored private var sessionReady = false
    /// Bumped whenever the voice changes, so a line queued before the session was
    /// ready doesn't start after a newer one replaced it.
    @ObservationIgnored private var voiceToken = 0

    init() {
        sessionSetup = Task.detached(priority: .userInitiated) {
            await AudioGuide.activateSession()
        }
    }

    /// Switches the audio session on. `@concurrent` guarantees this runs on a background
    /// thread — this project makes code main-thread by default, so without it the setup
    /// would quietly land back on the main thread.
    @concurrent
    nonisolated private static func activateSession() async {
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playback, options: [.mixWithOthers])
        try? session.setActive(true)
    }

    /// Runs `action` right away once the session is on, or as soon as it is.
    private func whenSessionReady(_ action: @escaping @MainActor () -> Void) {
        if sessionReady { action(); return }
        let setup = sessionSetup
        Task { @MainActor [weak self] in
            await setup.value
            self?.sessionReady = true
            action()
        }
    }

    /// Plays the recording named `clip` if it's in the app, otherwise speaks `text`.
    func play(_ clip: String, saying text: String) {
        guard !isMuted else { return }
        stopVoice()
        let token = voiceToken

        if let url = Self.recordingURL(named: clip) {
            // Even creating the player can touch the audio session, so wait for it first.
            whenSessionReady { [weak self] in
                guard let self, self.voiceToken == token, !self.isMuted,
                      let player = try? AVAudioPlayer(contentsOf: url) else { return }
                self.player = player
                player.play()
            }
            return
        }

        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = fallbackVoice
        // Natural pitch sounds far warmer than a raised "childlike" one; just a touch slower.
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.9
        whenSessionReady { [weak self] in
            guard let self, self.voiceToken == token, !self.isMuted else { return }
            self.synthesizer.speak(utterance)
        }
    }

    /// Plays a short sound effect (e.g. `sfxLetterDone`) on top of any voice line.
    func playEffect(_ name: String, volume: Float = 0.7) {
        guard !isMuted else { return }
        let effect: AVAudioPlayer
        if let cached = effects[name] {
            effect = cached
        } else {
            guard let url = Self.recordingURL(named: name),
                  let loaded = try? AVAudioPlayer(contentsOf: url) else { return }
            loaded.prepareToPlay()
            effects[name] = loaded
            effect = loaded
        }
        effect.volume = volume
        effect.currentTime = 0
        whenSessionReady { [weak self] in
            guard let self, !self.isMuted else { return }
            effect.play()
        }
    }

    /// Freezes whatever is playing (voice and effects) while the child has paused.
    func pause() {
        pausedPlayers = ([player] + Array(effects.values)).compactMap { $0 }.filter(\.isPlaying)
        pausedPlayers.forEach { $0.pause() }
        if synthesizer.isSpeaking { synthesizer.pauseSpeaking(at: .immediate) }
    }

    /// Carries on from exactly where `pause()` stopped.
    func resume() {
        guard !isMuted else { pausedPlayers = []; return }
        pausedPlayers.forEach { $0.play() }
        pausedPlayers = []
        if synthesizer.isPaused { synthesizer.continueSpeaking() }
    }

    private func stopVoice() {
        voiceToken += 1
        player?.stop()
        player = nil
        synthesizer.stopSpeaking(at: .immediate)
    }

    private func stop() {
        stopVoice()
        effects.values.forEach { $0.stop() }
        pausedPlayers = []
    }

    private static func recordingURL(named name: String) -> URL? {
        for ext in ["m4a", "mp3", "wav", "aac", "caf"] {
            if let url = Bundle.main.url(forResource: name, withExtension: ext) { return url }
        }
        return nil
    }

    /// The most natural English voice installed: Premium, then Enhanced, then default.
    /// (Premium/Enhanced voices only exist if downloaded in Settings › Accessibility ›
    /// Spoken Content › Voices; the app can't download them itself.)
    private static func bestVoice() -> AVSpeechSynthesisVoice? {
        let english = AVSpeechSynthesisVoice.speechVoices().filter {
            $0.language.hasPrefix("en") && !$0.voiceTraits.contains(.isNoveltyVoice)
        }
        func rank(_ v: AVSpeechSynthesisVoice) -> (Int, Int) {
            let quality: Int = switch v.quality {
            case .premium: 3
            case .enhanced: 2
            default: 1
            }
            // Prefer US English, then other English accents.
            return (quality, v.language == "en-US" ? 1 : 0)
        }
        return english.max { rank($0) < rank($1) } ?? AVSpeechSynthesisVoice(language: "en-US")
    }
}
