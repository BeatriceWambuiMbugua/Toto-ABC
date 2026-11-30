//
//  LetterPlayView.swift
//  Toto ABC
//
//  Steps 3–6 for one letter, plus the auto-advancing A→Z journey around it.
//
//  waiting → tracing → celebrating → countryReveal → transitioning (next letter)
//

import SwiftUI

enum LetterPlayState {
    case waiting
    case tracing
    case celebrating
    case countryReveal
    case transitioning
}

/// Timings from DESIGN_GUIDE.md §14 — tune these through testing with children.
enum JourneyTiming {
    static let fillSnap: Duration = .milliseconds(150)
    static let celebration: Duration = .milliseconds(1900)
    static let countryViewing: Duration = .milliseconds(3800)
}

// MARK: - Journey (A…Z)

struct LetterJourneyView: View {
    let startIndex: Int
    var onClose: () -> Void
    var onFinishedAlphabet: () -> Void

    @Environment(AudioGuide.self) private var audio
    @State private var index: Int

    init(startIndex: Int, onClose: @escaping () -> Void, onFinishedAlphabet: @escaping () -> Void) {
        self.startIndex = startIndex
        self.onClose = onClose
        self.onFinishedAlphabet = onFinishedAlphabet
        _index = State(initialValue: startIndex)
    }

    var body: some View {
        GeometryReader { proxy in
            let controlSize = max(48, min(60, proxy.size.height * 0.14))

            ZStack {
                LetterPlayView(journey: LetterJourney.all[index]) { advance() }
                    .id(index)
                    .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))

                JourneyControls(size: controlSize, onClose: onClose)
            }
            .clipped()
        }
        .ignoresSafeArea()
    }

    private func advance() {
        guard index + 1 < LetterJourney.all.count else {
            onFinishedAlphabet()
            return
        }
        withAnimation(.easeInOut(duration: 0.65)) { index += 1 }
    }
}

/// The only controls on the tracing journey: Close and Sound.
private struct JourneyControls: View {
    let size: CGFloat
    var onClose: () -> Void
    @Environment(AudioGuide.self) private var audio

    var body: some View {
        @Bindable var audio = audio
        VStack {
            HStack {
                RoundControlButton(systemName: "xmark", size: size, label: "Close", action: onClose)
                Spacer()
                RoundControlButton(
                    systemName: audio.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill",
                    size: size,
                    label: audio.isMuted ? "Turn sound on" : "Mute sound"
                ) { audio.isMuted.toggle() }
            }
            Spacer()
        }
        .padding(.horizontal, max(24, size * 0.6))
        .padding(.top, max(16, size * 0.35))
    }
}

struct RoundControlButton: View {
    let systemName: String
    let size: CGFloat
    let label: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: size * 0.38, weight: .bold))
                .foregroundStyle(Brand.indigo)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: size, height: size)
                .background(.white.opacity(0.92), in: Circle())
                .shadow(color: .black.opacity(0.12), radius: 8, y: 4)
        }
        .buttonStyle(SquishButtonStyle())
        .contentShape(Circle())
        .accessibilityLabel(label)
    }
}

// MARK: - One letter

struct LetterPlayView: View {
    let journey: LetterJourney
    var onFinished: () -> Void

    @Environment(AudioGuide.self) private var audio
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    @State private var state: LetterPlayState = .waiting
    @State private var showEyes = false
    @State private var blinking = false
    @State private var lookAt: CGPoint = .zero
    @State private var wiggle = 0
    @State private var showConfetti = false
    @State private var sequence: Task<Void, Never>?

    private var hasCelebrationArt: Bool { assetExists(journey.celebrationAsset) }

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let letterArea = CGSize(width: size.width * 0.6, height: size.height * 0.88)

            ZStack {
                PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)

                letterLayer(area: letterArea)
                    .frame(width: letterArea.width, height: letterArea.height)
                    .position(x: size.width / 2, y: size.height * 0.53)
                    .opacity(state == .countryReveal || state == .transitioning ? 0 : 1)

                if showConfetti && !reduceMotion {
                    FlagConfetti(colors: journey.flagColors,
                                 origin: CGPoint(x: size.width / 2, y: size.height * 0.45))
                }

                if state == .countryReveal || state == .transitioning {
                    CountryRevealView(journey: journey)
                        .transition(reduceMotion ? .opacity : .opacity.combined(with: .scale(scale: 1.08)))
                }
            }
            .frame(width: size.width, height: size.height)
        }
        .task(id: journey.id) {
            try? await Task.sleep(for: .milliseconds(450))
            audio.play("audioTrace\(journey.letter)", saying: "Let's trace \(journey.letter)!")
        }
        .onDisappear { sequence?.cancel() }
    }

    // MARK: Letter

    @ViewBuilder
    private func letterLayer(area: CGSize) -> some View {
        let box = TraceCanvas.letterBox(in: area)
        let eyeSize = box.height * 0.15
        let eyePoint = map(journey.eyeAnchor, into: box)
        let celebrating = state == .celebrating

        ZStack {
            TraceCanvas(
                letter: journey.letter,
                color: journey.letterColor,
                onFirstTouch: { state = .tracing },
                onComplete: { sequence = Task { try? await celebrate() } }
            )
            .opacity(celebrating && hasCelebrationArt ? 0 : 1)

            if celebrating && hasCelebrationArt {
                // Hand-made celebration artwork already has the eyes and flag confetti.
                Image(journey.celebrationAsset)
                    .resizable()
                    .scaledToFit()
                    .frame(height: area.height * 1.15)
                    .transition(.scale(scale: 0.7).combined(with: .opacity))
                    .accessibilityHidden(true)
            } else if showEyes {
                GooglyEyes(eyeSize: eyeSize, lookAt: lookAt, isBlinking: blinking)
                    .position(eyePoint)
                    .transition(.scale(scale: 0.2).combined(with: .opacity))
            }
        }
        .keyframeAnimator(initialValue: WiggleValues(), trigger: wiggle) { content, v in
            content
                .rotationEffect(.degrees(v.angle))
                .scaleEffect(v.scale)
        } keyframes: { _ in
            KeyframeTrack(\.angle) {
                CubicKeyframe(4, duration: 0.1)
                CubicKeyframe(-4, duration: 0.12)
                CubicKeyframe(4, duration: 0.12)
                CubicKeyframe(-3, duration: 0.12)
                CubicKeyframe(0, duration: 0.12)
            }
            KeyframeTrack(\.scale) {
                SpringKeyframe(1.04, duration: 0.2)
                SpringKeyframe(1.0, duration: 0.4)
            }
        }
    }

    // MARK: Sequence

    private func celebrate() async throws {
        guard state != .celebrating else { return }
        try await Task.sleep(for: JourneyTiming.fillSnap)

        withAnimation(.spring(response: 0.3, dampingFraction: 0.55)) {
            state = .celebrating
            showEyes = true
        }
        audio.play("audioLetter\(journey.letter)", saying: "\(journey.letter)!")
        showConfetti = true
        if !reduceMotion { wiggle += 1 }

        // Blink once.
        try await Task.sleep(for: .milliseconds(550))
        withAnimation(.easeInOut(duration: 0.07)) { blinking = true }
        try await Task.sleep(for: .milliseconds(140))
        withAnimation(.easeInOut(duration: 0.07)) { blinking = false }

        // Glance toward where the country will appear.
        try await Task.sleep(for: .milliseconds(500))
        withAnimation(.easeOut(duration: 0.25)) { lookAt = CGPoint(x: 1, y: -0.3) }

        try await Task.sleep(for: JourneyTiming.celebration - .milliseconds(1190))
        showConfetti = false
        withAnimation(.easeInOut(duration: 0.55)) { state = .countryReveal }
        try await Task.sleep(for: .milliseconds(300))
        audio.play("audioReveal\(journey.letter)", saying: journey.revealPhrase)

        try await Task.sleep(for: JourneyTiming.countryViewing)
        state = .transitioning
        onFinished()
    }
}

private struct WiggleValues {
    var angle: Double = 0
    var scale: Double = 1
}

#Preview(traits: .landscapeLeft) {
    LetterJourneyView(startIndex: 0, onClose: {}, onFinishedAlphabet: {})
        .environment(AudioGuide())
}
