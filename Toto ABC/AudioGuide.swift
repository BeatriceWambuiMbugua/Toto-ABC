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
    @ObservationIgnored private lazy var fallbackVoice = AudioGuide.bestVoice()

    init() {
        // Turning the audio session on can block for a moment, so do it off the main
        // thread to keep the first screen responsive.
        Task.detached(priority: .userInitiated) {
            let session = AVAudioSession.sharedInstance()
            try? session.setCategory(.playback, options: [.mixWithOthers])
            try? session.setActive(true)
        }
    }

    /// Plays the recording named `clip` if it's in the app, otherwise speaks `text`.
    func play(_ clip: String, saying text: String) {
        guard !isMuted else { return }
        stop()

        if let url = Self.recordingURL(named: clip),
           let player = try? AVAudioPlayer(contentsOf: url) {
            self.player = player
            player.play()
            return
        }

        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = fallbackVoice
        // Natural pitch sounds far warmer than a raised "childlike" one; just a touch slower.
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.9
        synthesizer.speak(utterance)
    }

    private func stop() {
        player?.stop()
        player = nil
        synthesizer.stopSpeaking(at: .immediate)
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
