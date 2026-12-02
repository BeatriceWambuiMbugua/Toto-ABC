//
//  ParentGuideView.swift
//  Toto ABC
//
//  A one-time walkthrough for grown-ups, shown the very first time the app opens.
//  Each step plays a small live demo built from the app's real pieces (letter shapes,
//  soap bubble, country scenes), so parents *see* what happens rather than read about it.
//  Next / Back move through it, Skip leaves at any time, then it hands over to the child.
//

import SwiftUI

struct ParentGuideView: View {
    var onContinue: () -> Void

    @State private var step = 0
    @State private var appeared = false

    /// Set once the guide has been finished or skipped, so it only shows on first launch.
    static let seenKey = "parentGuide.seen"

    static var shouldShow: Bool {
        #if DEBUG
        // Launch argument `-parentGuide YES` shows it again for testing.
        if UserDefaults.standard.bool(forKey: "parentGuide") { return true }
        #endif
        return !UserDefaults.standard.bool(forKey: seenKey)
    }

    private let steps: [GuideStep] = [
        GuideStep(color: Color(hex: "#FF4D6D"),
                  title: "Trace with one finger",
                  text: "A soap bubble shows the way. Your child drags it along the letter and the color follows. There are no wrong answers."),
        GuideStep(color: Color(hex: "#2EC4B6"),
                  title: "Meet a country",
                  text: "Every finished letter opens a country: its flag, an animal, and its name said out loud. Turn the sound on!"),
        GuideStep(color: Color(hex: "#FF9F1C"),
                  title: "Picks up where you left off",
                  text: "Progress is saved on this device and in your iCloud. To start over, hold ↻ on the ABC screen for 2 seconds."),
        GuideStep(color: Color(hex: "#3D7BFF"),
                  title: "Safe for little hands",
                  text: "No ads, no links out of the app, no data collected. It works fully offline."),
    ]

    var body: some View {
        GeometryReader { proxy in
            let w = proxy.size.width
            // Sizes follow the height, but never so big that they outgrow the width on
            // the squarer 4:3 iPads.
            let h = min(proxy.size.height, w / 1.5)
            let stageW = min(w * 0.47, h * 1.15)
            // The demo frame takes the shape of this device's country art (wide on iPhone,
            // 4:3 on iPad), so the country step fills it edge to edge.
            let art = UIImage(named: LetterJourney.all[0].sceneAsset)?.size ?? CGSize(width: 4, height: 3)
            let stageH = min(h * 0.78, stageW * art.height / art.width)

            ZStack {
                PastelBackground(asset: "bgPastelLavender", fallback: Brand.lavender)

                HStack(spacing: w * 0.04) {
                    // Live demo of this step.
                    ZStack {
                        switch step {
                        case 0: TraceDemo()
                        case 1: RevealDemo()
                        case 2: RestartDemo()
                        default: SafeDemo(height: stageH)
                        }
                    }
                    .id(step)
                    .transition(.asymmetric(insertion: .scale(scale: 0.9).combined(with: .opacity),
                                            removal: .opacity))
                    .frame(width: stageW, height: stageH)
                    .clipShape(RoundedRectangle(cornerRadius: h * 0.06))
                    .overlay(RoundedRectangle(cornerRadius: h * 0.06).stroke(.white, lineWidth: 5))
                    .shadow(color: Brand.indigo.opacity(0.2), radius: 18, y: 10)
                    .accessibilityHidden(true)

                    explanation(h: h)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal, w * 0.05)
                .opacity(appeared ? 1 : 0)
                .offset(y: appeared ? 0 : 16)

                // Skip, out of the way in the top corner.
                if step < steps.count - 1 {
                    Button("Skip", action: finish)
                        .font(.system(size: h * 0.04, weight: .semibold, design: .rounded))
                        .foregroundStyle(Brand.indigo.opacity(0.7))
                        .padding(.horizontal, h * 0.04)
                        .padding(.vertical, h * 0.015)
                        .background(.white.opacity(0.6), in: Capsule())
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
                        .padding(h * 0.05)
                        .accessibilityHint("Closes the guide for grown-ups")
                }
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.8)) { appeared = true }
        }
    }

    private func explanation(h: CGFloat) -> some View {
        let current = steps[step]
        let isLast = step == steps.count - 1

        return VStack(alignment: .leading, spacing: h * 0.035) {
            Text(step == 0 ? "For grown-ups" : "Step \(step + 1) of \(steps.count)")
                .font(.system(size: h * 0.034, weight: .bold, design: .rounded))
                .textCase(.uppercase)
                .kerning(1)
                .foregroundStyle(current.color)

            VStack(alignment: .leading, spacing: h * 0.02) {
                Text(current.title)
                    .font(.system(size: h * 0.068, weight: .heavy, design: .rounded))
                    .foregroundStyle(Brand.indigo)
                    .fixedSize(horizontal: false, vertical: true)
                Text(current.text)
                    .font(.system(size: h * 0.04, weight: .medium, design: .rounded))
                    .foregroundStyle(Brand.indigo.opacity(0.75))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .id(step)
            .transition(.opacity)
            .minimumScaleFactor(0.8)
            .accessibilityElement(children: .combine)

            // Progress dots.
            HStack(spacing: h * 0.015) {
                ForEach(steps.indices, id: \.self) { i in
                    Capsule()
                        .fill(i == step ? current.color : Brand.indigo.opacity(0.2))
                        .frame(width: i == step ? h * 0.06 : h * 0.02, height: h * 0.02)
                }
            }
            .accessibilityElement()
            .accessibilityLabel("Step \(step + 1) of \(steps.count)")

            HStack(spacing: h * 0.03) {
                if step > 0 {
                    Button { move(by: -1) } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: h * 0.045, weight: .bold))
                            .foregroundStyle(Brand.indigo)
                            .frame(width: h * 0.12, height: h * 0.12)
                            .background(.white.opacity(0.8), in: Circle())
                    }
                    .buttonStyle(SquishButtonStyle())
                    .accessibilityLabel("Back")
                }

                Button { isLast ? finish() : move(by: 1) } label: {
                    HStack(spacing: h * 0.02) {
                        Text(isLast ? "Let's go!" : "Next")
                        Image(systemName: isLast ? "play.fill" : "chevron.right")
                    }
                    .font(.system(size: h * 0.046, weight: .heavy, design: .rounded))
                    .lineLimit(1)
                    .fixedSize()
                    .foregroundStyle(.white)
                    .padding(.horizontal, h * 0.055)
                    .frame(height: h * 0.12)
                    .background(
                        Capsule().fill(LinearGradient(colors: [Brand.purple, Color(hex: "#7B4DFF")],
                                                      startPoint: .leading, endPoint: .trailing))
                    )
                    .shadow(color: Brand.purple.opacity(0.35), radius: 10, y: 6)
                }
                .buttonStyle(SquishButtonStyle())
                .accessibilityHint(isLast ? "Hands the app to your child" : "")
            }
        }
    }

    private func move(by delta: Int) {
        withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) {
            step = min(max(step + delta, 0), steps.count - 1)
        }
    }

    private func finish() {
        UserDefaults.standard.set(true, forKey: Self.seenKey)
        onContinue()
    }

    private struct GuideStep {
        let color: Color
        let title: String
        let text: String
    }
}

// MARK: - Step 1: tracing

/// The letter A tracing itself: the bubble glides along each stroke with a finger on it,
/// and the color fills in behind, exactly like in the app. Loops.
private struct TraceDemo: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let journey = LetterJourney.all[0]
    private let strokes = LetterStrokes.strokes(for: "A")

    private let strokeTime = 1.3
    private let gap = 0.35
    private let hold = 1.4

    var body: some View {
        GeometryReader { proxy in
            let box = TraceCanvas.letterBox(in: proxy.size)
            let lineWidth = box.height * 0.17
            let style = StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round)

            ZStack {
                PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)

                TimelineView(.animation(paused: reduceMotion)) { timeline in
                    let (active, progress) = reduceMotion
                        ? (strokes.count, 0.0)
                        : position(at: timeline.date.timeIntervalSinceReferenceDate)

                    ZStack {
                        LetterPath(strokes: strokes, box: box)
                            .stroke(journey.letterColor.opacity(0.2), style: style)
                        TracedPath(strokes: strokes, activeStroke: active, progress: progress, box: box)
                            .stroke(journey.letterColor, style: style)

                        if active < strokes.count {
                            let tip = point(stroke: active, progress: progress, box: box)
                            SoapBubble(size: lineWidth * 0.95)
                                .position(tip)
                            Image(systemName: "hand.point.up.left.fill")
                                .font(.system(size: lineWidth * 0.75))
                                .foregroundStyle(Color(hex: "#FFD7B0"))
                                .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
                                .position(x: tip.x + lineWidth * 0.35, y: tip.y + lineWidth * 0.5)
                        }
                    }
                }
            }
        }
    }

    /// Which stroke is being drawn and how far along it (in sample points).
    /// `active == strokes.count` means the whole letter is finished (the hold at the end).
    private func position(at time: TimeInterval) -> (Int, Double) {
        let perStroke = strokeTime + gap
        let cycle = Double(strokes.count) * perStroke + hold
        let t = time.truncatingRemainder(dividingBy: cycle)
        let s = Int(t / perStroke)
        guard s < strokes.count else { return (strokes.count, 0) }
        let local = min((t - Double(s) * perStroke) / strokeTime, 1)
        let eased = local * local * (3 - 2 * local)
        return (s, max(0.06, eased * Double(strokes[s].points.count - 1)))
    }

    private func point(stroke s: Int, progress: Double, box: CGRect) -> CGPoint {
        let points = strokes[s].points
        let i = min(Int(progress), points.count - 1)
        let j = min(i + 1, points.count - 1)
        let f = progress - Double(i)
        let a = map(points[i], into: box), b = map(points[j], into: box)
        return CGPoint(x: a.x + (b.x - a.x) * f, y: a.y + (b.y - a.y) * f)
    }
}

// MARK: - Step 2: country reveal

/// The finished letter pops, then the country scene appears with its name — cycling
/// through a few countries so parents get a feel for the variety.
private struct RevealDemo: View {
    @State private var index = 0
    @State private var showScene = false
    private let picks = ["A", "J", "K", "M"]

    var body: some View {
        let journey = LetterJourney.all.first { $0.letter == picks[index] } ?? LetterJourney.all[0]
        GeometryReader { proxy in
            let h = proxy.size.height
            ZStack {
                PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)
                Text(journey.letter)
                    .font(.system(size: h * 0.6, weight: .black, design: .rounded))
                    .foregroundStyle(journey.letterColor)
                    .shadow(color: journey.letterColor.mix(with: .black, by: 0.3), radius: 0, y: h * 0.02)
                    .scaleEffect(showScene ? 1.4 : 1)
                    .opacity(showScene ? 0 : 1)

                if showScene {
                    CountryRevealView(journey: journey)
                        .id(journey.id)
                        .transition(.opacity.combined(with: .scale(scale: 1.08)))
                }
            }
        }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(1000))
                withAnimation(.easeInOut(duration: 0.5)) { showScene = true }
                try? await Task.sleep(for: .milliseconds(2600))
                withAnimation(.easeInOut(duration: 0.4)) { showScene = false }
                try? await Task.sleep(for: .milliseconds(400))
                index = (index + 1) % picks.count
            }
        }
    }
}

// MARK: - Step 3: saved progress and restart

/// The ABC screen as the parent will see it: "next time: M" is remembered, and a finger
/// holds the ↻ button until its ring fills and the restart question appears. Loops.
private struct RestartDemo: View {
    @State private var holding = false
    @State private var asked = false

    var body: some View {
        GeometryReader { proxy in
            let h = proxy.size.height
            let w = proxy.size.width
            let button = h * 0.17

            ZStack {
                PastelBackground(asset: "bgPastelLavender", fallback: Brand.lavender)

                // Mini ABC card, picking up at M.
                VStack(spacing: h * 0.02) {
                    Text("M")
                        .font(.system(size: h * 0.3, weight: .black, design: .rounded))
                        .foregroundStyle(LetterJourney.all[12].letterColor)
                    Label("Picks up at M", systemImage: "bookmark.fill")
                        .font(.system(size: h * 0.055, weight: .bold, design: .rounded))
                        .foregroundStyle(Brand.indigo)
                }
                .frame(width: w * 0.5, height: h * 0.58)
                .background(
                    RoundedRectangle(cornerRadius: h * 0.06)
                        .fill(LinearGradient(colors: [Color(hex: "#FFF8EC"), Color(hex: "#FBE7CC")],
                                             startPoint: .topLeading, endPoint: .bottomTrailing))
                        .shadow(color: Brand.indigo.opacity(0.2), radius: 10, y: 6)
                )
                .rotationEffect(.degrees(-5))
                .position(x: w * 0.45, y: h * 0.55)

                // The ↻ button with its filling ring and a finger holding it.
                ZStack {
                    Circle().fill(.white.opacity(0.75))
                    Circle()
                        .trim(from: 0, to: holding ? 1 : 0)
                        .stroke(Brand.indigo, style: StrokeStyle(lineWidth: button * 0.09, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .padding(button * 0.05)
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: button * 0.42, weight: .bold, design: .rounded))
                        .foregroundStyle(Brand.indigo.opacity(0.75))
                }
                .frame(width: button, height: button)
                .position(x: w - button * 0.9, y: button * 0.9)

                Image(systemName: "hand.point.up.left.fill")
                    .font(.system(size: button * 0.7))
                    .foregroundStyle(Color(hex: "#FFD7B0"))
                    .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
                    .position(x: w - button * 0.55, y: button * 1.45)
                    .scaleEffect(holding ? 0.92 : 1, anchor: .topTrailing)

                if asked {
                    VStack(spacing: h * 0.025) {
                        Text("Start again from A?")
                            .font(.system(size: h * 0.06, weight: .bold, design: .rounded))
                        Text("Start from A")
                            .font(.system(size: h * 0.05, weight: .semibold, design: .rounded))
                            .padding(.horizontal, h * 0.06)
                            .padding(.vertical, h * 0.02)
                            .background(Brand.indigo.opacity(0.1), in: Capsule())
                    }
                    .foregroundStyle(Brand.indigo)
                    .padding(h * 0.05)
                    .background(.white.opacity(0.95), in: RoundedRectangle(cornerRadius: h * 0.05))
                    .shadow(color: .black.opacity(0.15), radius: 10, y: 5)
                    .position(x: w * 0.62, y: h * 0.5)
                    .transition(.scale(scale: 0.85).combined(with: .opacity))
                }
            }
        }
        .task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .milliseconds(900))
                withAnimation(.linear(duration: 2)) { holding = true }
                try? await Task.sleep(for: .milliseconds(2100))
                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) { asked = true; holding = false }
                try? await Task.sleep(for: .milliseconds(2000))
                withAnimation(.easeOut(duration: 0.3)) { asked = false }
                try? await Task.sleep(for: .milliseconds(500))
            }
        }
    }
}

// MARK: - Step 4: safety

/// A friendly shield, with the promises ticking in one by one.
private struct SafeDemo: View {
    let height: CGFloat
    @State private var shown = 0

    private let items: [(String, String)] = [
        ("No ads", "megaphone.fill"),
        ("No links out", "link"),
        ("No data collected", "hand.raised.fill"),
        ("Works offline", "wifi.slash"),
    ]

    var body: some View {
        let h = height
        ZStack {
            PastelBackground(asset: "bgPastelLavender", fallback: Brand.lavender)
            HStack(spacing: h * 0.07) {
                Image(systemName: "checkmark.shield.fill")
                    .font(.system(size: h * 0.3))
                    .foregroundStyle(.white, Color(hex: "#3D7BFF"))
                    .shadow(color: Color(hex: "#3D7BFF").opacity(0.35), radius: 12, y: 6)
                    .scaleEffect(shown == items.count ? 1.06 : 1)

                VStack(alignment: .leading, spacing: h * 0.035) {
                    ForEach(items.indices, id: \.self) { i in
                        HStack(spacing: h * 0.03) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color(hex: "#43AA8B"))
                            Text(items[i].0)
                                .foregroundStyle(Brand.indigo)
                        }
                        .font(.system(size: h * 0.065, weight: .bold, design: .rounded))
                        .opacity(i < shown ? 1 : 0.15)
                        .offset(x: i < shown ? 0 : h * 0.04)
                    }
                }
            }
        }
        .task {
            while !Task.isCancelled {
                for i in 1...items.count {
                    try? await Task.sleep(for: .milliseconds(450))
                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) { shown = i }
                }
                try? await Task.sleep(for: .milliseconds(2500))
                withAnimation(.easeOut(duration: 0.3)) { shown = 0 }
                try? await Task.sleep(for: .milliseconds(400))
            }
        }
    }
}

#Preview(traits: .landscapeLeft) {
    ParentGuideView {}
}
