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
    /// From the letter waking up until the country appears (pop, look around, blink, glance).
    static let celebration: Duration = .milliseconds(2600)
    static let countryViewing: Duration = .milliseconds(3800)
}

// MARK: - Journey (A…Z)

struct LetterJourneyView: View {
    let startIndex: Int
    var onClose: () -> Void
    var onFinishedAlphabet: () -> Void

    @Environment(AudioGuide.self) private var audio
    @Environment(ProgressStore.self) private var progress
    @State private var index: Int
    /// True while the child has paused by tapping the background.
    @State private var isPaused = false
    /// Direction of the last move, so a letter slides in from the correct side.
    @State private var goingBack = false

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
                LetterPlayView(
                    journey: LetterJourney.all[index],
                    isPaused: $isPaused,
                    onBack: goBack,
                    onTraced: { traced(index) },
                    onFinished: advance
                )
                .id(index)
                .transition(goingBack
                    ? .asymmetric(insertion: .move(edge: .leading), removal: .move(edge: .trailing))
                    : .asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))

                if isPaused {
                    PauseOverlay { isPaused = false }
                        .transition(.opacity)
                }

                JourneyControls(size: controlSize, onClose: onClose)
            }
            .animation(.easeInOut(duration: 0.25), value: isPaused)
            .clipped()
        }
        .ignoresSafeArea()
        .onChange(of: isPaused) { _, paused in
            if paused { audio.pause() } else { audio.resume() }
        }
        // Remember the letter on screen, so reopening the app comes back to it.
        .onAppear { progress.reached(index) }
        .onChange(of: index) { _, newIndex in progress.reached(newIndex) }
    }

    /// A letter was fully traced: record it, and make the next letter the place to resume,
    /// so closing the app during the celebration doesn't send the child back to redo it.
    private func traced(_ i: Int) {
        progress.finished(LetterJourney.all[i].letter)
        if i + 1 < LetterJourney.all.count {
            progress.reached(i + 1)
        } else {
            progress.finishedAlphabet()
        }
    }

    private func advance() {
        guard index + 1 < LetterJourney.all.count else {
            onFinishedAlphabet()
            return
        }
        move(to: index + 1, back: false)
    }

    /// Swipe back: return to the previous letter to trace it again.
    private func goBack() {
        guard index > 0, !isPaused else { return }
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        move(to: index - 1, back: true)
    }

    private func move(to newIndex: Int, back: Bool) {
        goingBack = back
        isPaused = false
        // Let the slide direction settle before the letter changes, so it animates correctly.
        DispatchQueue.main.async {
            withAnimation(.easeInOut(duration: back ? 0.5 : 0.65)) { index = newIndex }
        }
    }
}

/// Shown after the child taps the background: everything waits until they tap again.
private struct PauseOverlay: View {
    var onResume: () -> Void
    @State private var breathe = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size.height * 0.3
            ZStack {
                Color(hex: "#1A1033").opacity(0.35)
                Image(systemName: "play.fill")
                    .font(.system(size: size * 0.42, weight: .heavy))
                    .foregroundStyle(Brand.indigo)
                    .offset(x: size * 0.04) // optically center the triangle
                    .frame(width: size, height: size)
                    .background(.white, in: Circle())
                    .shadow(color: .black.opacity(0.2), radius: 14, y: 6)
                    .scaleEffect(breathe ? 1.07 : 1)
            }
            .frame(width: proxy.size.width, height: proxy.size.height)
            .contentShape(Rectangle())
            .onTapGesture(perform: onResume) // tap anywhere to carry on
        }
        .ignoresSafeArea()
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Paused")
        .accessibilityHint("Tap to keep playing")
        .accessibilityAddTraits(.isButton)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { breathe = true }
        }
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
    /// Shared with the journey so a tap on the background pauses everything.
    @Binding var isPaused: Bool
    var onBack: () -> Void = {}
    /// Called the moment the last stroke is traced (before the celebration plays).
    var onTraced: () -> Void = {}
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

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let letterArea = CGSize(width: size.width * 0.6, height: size.height * 0.88)

            ZStack {
                PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)
                // A soft wash of the same pastel quiets the clouds and stars so the letter
                // is the only thing asking for attention while the child traces.
                journey.theme.backgroundColor.opacity(0.4)
                    .ignoresSafeArea()
                    .accessibilityHidden(true)

                // Touching the background (outside the letter) pauses; swiping goes back.
                Color.clear
                    .contentShape(Rectangle())
                    .onTapGesture { isPaused = true }
                    .gesture(swipeBack)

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
                        .contentShape(Rectangle())
                        .onTapGesture { isPaused = true }
                        .gesture(swipeBack)
                        .transition(reduceMotion ? .opacity : .opacity.combined(with: .scale(scale: 1.08)))
                }
            }
            .frame(width: size.width, height: size.height)
        }
        .task(id: journey.id) {
            try? await wait(.milliseconds(450))
            guard !Task.isCancelled else { return }
            audio.play("audioTrace\(journey.letter)", saying: "Let's trace \(journey.letter)!")
        }
        .onDisappear { sequence?.cancel() }
    }

    /// A deliberate horizontal swipe to the right (like turning back a page) takes the child back to the previous letter.
    private var swipeBack: some Gesture {
        DragGesture(minimumDistance: 24)
            .onEnded { value in
                let dx = value.translation.width, dy = value.translation.height
                let flick = value.predictedEndTranslation.width
                if (dx > 90 || flick > 180) && abs(dx) > abs(dy) * 1.5 {
                    onBack()
                }
            }
    }

    /// Like `Task.sleep`, but the clock stops while the child has paused.
    private func wait(_ duration: Duration) async throws {
        var remaining = duration
        let tick: Duration = .milliseconds(40)
        while remaining > .zero {
            let step = min(tick, remaining)
            try await Task.sleep(for: step)
            if !isPaused { remaining -= step }
        }
    }

    // MARK: Letter

    @ViewBuilder
    private func letterLayer(area: CGSize) -> some View {
        let box = TraceCanvas.letterBox(in: area)
        let eyeSize = box.height * 0.15
        let eyePoint = map(journey.eyeAnchor, into: box)

        ZStack {
            TraceCanvas(
                letter: journey.letter,
                color: journey.letterColor,
                onFirstTouch: { state = .tracing },
                onStrokeDone: { audio.playEffect("sfxStrokeDone", volume: 0.55) },
                onBackgroundTap: { isPaused = true },
                onSwipeBack: onBack,
                onComplete: {
                    onTraced()
                    sequence = Task { try? await celebrate() }
                }
            )

            // The letter the child just traced wakes up: googly eyes pop onto it.
            if showEyes {
                GooglyEyes(eyeSize: eyeSize, lookAt: lookAt, isBlinking: blinking)
                    .position(eyePoint)
                    .transition(.scale(scale: 0.05).combined(with: .opacity))
            }
        }
        // Celebration: the whole letter pops up with a happy hop, squash and wiggle.
        .keyframeAnimator(initialValue: CelebrationPop(), trigger: wiggle) { content, v in
            content
                .scaleEffect(x: v.scaleX, y: v.scaleY, anchor: .bottom)
                .rotationEffect(.degrees(v.angle), anchor: .bottom)
                .offset(y: v.lift)
        } keyframes: { _ in
            KeyframeTrack(\.scaleY) {
                CubicKeyframe(0.9, duration: 0.12)    // crouch…
                SpringKeyframe(1.12, duration: 0.22)  // …and spring up
                SpringKeyframe(0.96, duration: 0.18)
                SpringKeyframe(1.0, duration: 0.3)
            }
            KeyframeTrack(\.scaleX) {
                CubicKeyframe(1.08, duration: 0.12)
                SpringKeyframe(0.94, duration: 0.22)
                SpringKeyframe(1.02, duration: 0.18)
                SpringKeyframe(1.0, duration: 0.3)
            }
            KeyframeTrack(\.lift) {
                CubicKeyframe(0, duration: 0.12)
                CubicKeyframe(-26, duration: 0.2)     // hop
                CubicKeyframe(0, duration: 0.2)
                SpringKeyframe(0, duration: 0.3)
            }
            KeyframeTrack(\.angle) {
                CubicKeyframe(0, duration: 0.5)
                CubicKeyframe(5, duration: 0.11)      // happy wiggle after landing
                CubicKeyframe(-5, duration: 0.13)
                CubicKeyframe(4, duration: 0.13)
                CubicKeyframe(-2, duration: 0.12)
                CubicKeyframe(0, duration: 0.12)
            }
        }
    }

    // MARK: Sequence

    private func celebrate() async throws {
        guard state != .celebrating else { return }
        // Instant "you did it!" sound the moment the last stroke is finished.
        audio.playEffect("sfxLetterDone", volume: 0.65)
        try await wait(JourneyTiming.fillSnap)

        state = .celebrating
        showConfetti = true
        if !reduceMotion { wiggle += 1 }

        // Eyes pop on with a bouncy overshoot just as the letter springs up.
        try await wait(.milliseconds(140))
        withAnimation(.spring(response: 0.32, dampingFraction: 0.45)) { showEyes = true }

        // The voice cheers the letter once the chime has rung out a little.
        try await wait(.milliseconds(260))
        audio.play("audioLetter\(journey.letter)", saying: "\(journey.letter)!")

        // Look one way, then the other — "Where am I? What's happening?"
        try await wait(.milliseconds(160))
        withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) { lookAt = CGPoint(x: -1, y: 0) }
        try await wait(.milliseconds(380))
        withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) { lookAt = CGPoint(x: 1, y: 0) }
        try await wait(.milliseconds(380))
        withAnimation(.spring(response: 0.25, dampingFraction: 0.6)) { lookAt = .zero }

        // Blink once.
        try await wait(.milliseconds(220))
        withAnimation(.easeInOut(duration: 0.07)) { blinking = true }
        try await wait(.milliseconds(140))
        withAnimation(.easeInOut(duration: 0.07)) { blinking = false }

        // Glance toward where the country will appear.
        try await wait(.milliseconds(260))
        withAnimation(.easeOut(duration: 0.25)) { lookAt = CGPoint(x: 1, y: -0.4) }

        try await wait(JourneyTiming.celebration - .milliseconds(1940))
        showConfetti = false
        withAnimation(.easeInOut(duration: 0.55)) { state = .countryReveal }
        try await wait(.milliseconds(300))
        audio.play("audioReveal\(journey.letter)", saying: journey.revealPhrase)

        try await wait(JourneyTiming.countryViewing)
        state = .transitioning
        onFinished()
    }
}

private struct CelebrationPop {
    var scaleX: Double = 1
    var scaleY: Double = 1
    var lift: Double = 0
    var angle: Double = 0
}

#Preview(traits: .landscapeLeft) {
    LetterJourneyView(startIndex: 0, onClose: {}, onFinishedAlphabet: {})
        .environment(AudioGuide())
        .environment(ProgressStore())
}
