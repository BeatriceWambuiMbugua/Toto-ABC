//
//  OnboardingView.swift
//  Toto ABC
//
//  Step 1 — a warm, inviting start screen with one big Start button.
//

import SwiftUI

struct OnboardingView: View {
    var onStart: () -> Void

    @Environment(AudioGuide.self) private var audio
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var float = false
    @State private var pulse = false
    // The globe's little life: where it looks, blinking, and a wiggle when tapped.
    @State private var lookAt: CGPoint = .zero
    @State private var blinking = false
    @State private var wiggles = 0

    var body: some View {
        GeometryReader { proxy in
            // Sizes follow the height, but are capped by the width so the title and globe
            // still sit side by side on the squarer 4:3 iPads.
            let h = min(proxy.size.height, proxy.size.width / 1.55)
            let globe = h * 0.5

            ZStack {
                PastelBackground(asset: "bgPastelLavender", fallback: AlphabetTheme.lavender.backgroundColor)

                HStack(spacing: h * 0.08) {
                    VStack(spacing: h * 0.06) {
                        BrandTitle(size: h * 0.15)
                        startButton(h: h)
                    }

                    ZStack {
                        // Letter bubbles drift up from behind the globe — this is an ABC app.
                        if !reduceMotion {
                            LetterBubbles(area: globe)
                        }

                        // The plane's path goes behind the globe on the far side…
                        OrbitingPlane(globe: globe, layer: .back, isStill: reduceMotion)

                        HappyGlobe(size: globe, lookAt: lookAt, isBlinking: blinking)
                            .keyframeAnimator(initialValue: 0.0, trigger: wiggles) { view, angle in
                                view.rotationEffect(.degrees(angle))
                            } keyframes: { _ in
                                KeyframeTrack {
                                    SpringKeyframe(-9, duration: 0.12)
                                    SpringKeyframe(8, duration: 0.14)
                                    SpringKeyframe(-5, duration: 0.14)
                                    SpringKeyframe(0, duration: 0.3)
                                }
                            }
                            .contentShape(Circle())
                            .onTapGesture { tickleGlobe() }

                        // …and in front of it on the near side.
                        OrbitingPlane(globe: globe, layer: .front, isStill: reduceMotion)
                    }
                    .frame(width: globe * 1.5, height: globe * 1.3)
                    .offset(y: float ? -8 : 8)
                }
            }
        }
        .onAppear {
            audio.play("audioWelcome", saying: "Little Global Explorers!")
            TraceHaptics.prepare()
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) { float = true }
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { pulse = true }
        }
        .task { await lookAround() }
    }

    /// A big, friendly Start button with a play symbol, so it reads even before a child can read.
    private func startButton(h: CGFloat) -> some View {
        Button(action: onStart) {
            HStack(spacing: h * 0.03) {
                Image(systemName: "play.fill")
                    .font(.system(size: h * 0.06, weight: .black))
                    .foregroundStyle(Brand.purple)
                    .frame(width: h * 0.12, height: h * 0.12)
                    .background(Circle().fill(.white))
                Text("Start")
                    .font(.system(size: h * 0.095, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
            }
            .padding(.leading, h * 0.025)
            .padding(.trailing, h * 0.1)
            .padding(.vertical, h * 0.025)
            .background(
                Capsule()
                    .fill(LinearGradient(
                        colors: [Color(hex: "#7B4DFF"), Brand.purple],
                        startPoint: .top, endPoint: .bottom))
            )
            .overlay(Capsule().stroke(.white.opacity(0.6), lineWidth: 3))
            // A soft glow that breathes in time with the pulse: "tap me!"
            .shadow(color: Brand.purple.opacity(pulse ? 0.6 : 0.3), radius: pulse ? 18 : 10, y: 6)
            .scaleEffect(pulse ? 1.06 : 1)
        }
        .buttonStyle(SquishButtonStyle())
        .accessibilityLabel("Start")
        .accessibilityHint("Begin exploring the alphabet")
    }

    /// The globe glances around and blinks now and then, so it feels alive.
    private func lookAround() async {
        let spots: [CGPoint] = [.zero, CGPoint(x: -0.8, y: -0.2), CGPoint(x: 0.8, y: -0.3),
                                CGPoint(x: -0.6, y: 0.5), CGPoint(x: 0.7, y: 0.4), CGPoint(x: 0, y: -0.7)]
        var i = 0
        while !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(Int.random(in: 1400...2400)))
            i = (i + Int.random(in: 1..<spots.count)) % spots.count
            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) { lookAt = spots[i] }
            if Bool.random() {
                try? await Task.sleep(for: .milliseconds(500))
                withAnimation(.easeIn(duration: 0.08)) { blinking = true }
                try? await Task.sleep(for: .milliseconds(120))
                withAnimation(.easeOut(duration: 0.1)) { blinking = false }
            }
        }
    }

    /// Tapping the globe makes it wiggle and blink with a little chime.
    private func tickleGlobe() {
        wiggles += 1
        TraceHaptics.strokeDone()
        audio.playEffect("sfxStrokeDone", volume: 0.5)
        withAnimation(.spring(response: 0.3, dampingFraction: 0.5)) { lookAt = CGPoint(x: 0, y: -0.6) }
        Task {
            try? await Task.sleep(for: .milliseconds(150))
            withAnimation(.easeIn(duration: 0.08)) { blinking = true }
            try? await Task.sleep(for: .milliseconds(140))
            withAnimation(.easeOut(duration: 0.1)) { blinking = false }
        }
    }
}

/// The little plane flies a tilted loop around the globe, leaving a dotted trail.
/// It's drawn twice — once behind the globe and once in front — and each copy only
/// shows on its own half of the loop, so the plane really goes *around* the earth.
private struct OrbitingPlane: View {
    enum Layer { case back, front }
    let globe: CGFloat
    let layer: Layer
    var isStill = false

    var body: some View {
        TimelineView(.animation(paused: isStill)) { timeline in
            let t = isStill ? 0.0 : timeline.date.timeIntervalSinceReferenceDate
            Canvas { context, size in
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                let rx = globe * 0.68, ry = globe * 0.2, tilt = -0.32
                // Point on the tilted loop at angle a; sin(a) > 0 is the near (front) side.
                func point(_ a: Double) -> CGPoint {
                    let x = rx * cos(a), y = ry * sin(a)
                    return CGPoint(x: center.x + x * cos(tilt) - y * sin(tilt),
                                   y: center.y + x * sin(tilt) + y * cos(tilt))
                }
                func isFront(_ a: Double) -> Bool { sin(a) > 0 }
                let a = isStill ? 5.4 : t * 0.75 // one loop about every 8 seconds
                let wantFront = layer == .front

                // Dotted trail behind the plane, fading out.
                for k in 1...14 {
                    let b = a - Double(k) * 0.11
                    guard isFront(b) == wantFront else { continue }
                    let p = point(b)
                    let r = globe * 0.012 * (1 - Double(k) / 18)
                    context.fill(Path(ellipseIn: CGRect(x: p.x - r, y: p.y - r, width: r * 2, height: r * 2)),
                                 with: .color(.white.opacity(0.85 * (1 - Double(k) / 15))))
                }

                guard isFront(a) == wantFront else { return }
                let p = point(a), ahead = point(a + 0.01)
                let heading = atan2(ahead.y - p.y, ahead.x - p.x)
                // A touch smaller when it's on the far side.
                let scale = 0.8 + 0.25 * (sin(a) + 1) / 2
                var ctx = context
                ctx.translateBy(x: p.x, y: p.y)
                ctx.rotate(by: .radians(heading))
                ctx.scaleBy(x: scale, y: scale)
                let plane = ctx.resolve(Image(systemName: "airplane"))
                let s = globe * 0.2
                var shaded = plane
                shaded.shading = .color(Color(hex: "#3D7BFF"))
                ctx.draw(shaded, in: CGRect(x: -s / 2, y: -s / 2, width: s, height: s))
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// Soap bubbles with letters inside rise gently from behind the globe and fade away.
private struct LetterBubbles: View {
    let area: CGFloat

    private struct Bubble {
        let letter: String
        let color: Color
        let x: Double      // -1…1 across the globe
        let delay: Double
        let size: Double   // relative to the globe
    }

    private let bubbles: [Bubble] = [
        Bubble(letter: "A", color: Color(hex: "#FF4D6D"), x: -0.75, delay: 0.0, size: 0.24),
        Bubble(letter: "B", color: Color(hex: "#2EC4B6"), x: 0.7, delay: 1.6, size: 0.22),
        Bubble(letter: "C", color: Color(hex: "#FF9F1C"), x: -0.25, delay: 3.2, size: 0.2),
        Bubble(letter: "D", color: Color(hex: "#9B5DE5"), x: 0.35, delay: 4.8, size: 0.21),
        Bubble(letter: "E", color: Color(hex: "#3D7BFF"), x: -0.6, delay: 6.4, size: 0.19),
    ]
    private let period = 8.0

    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate
            ZStack {
                ForEach(bubbles.indices, id: \.self) { i in
                    let b = bubbles[i]
                    let f = ((t + period - b.delay).truncatingRemainder(dividingBy: period)) / period
                    let size = area * b.size * 1.35
                    // Rise from the globe's middle to well above it, swaying side to side.
                    let y = area * (0.15 - 1.05 * f)
                    let x = area * 0.5 * b.x + sin(f * .pi * 3 + Double(i)) * area * 0.05
                    let opacity = min(1, f / 0.15) * min(1, (1 - f) / 0.2)
                    let wobble = sin(t * 5 + Double(i)) * 0.04

                    SoapBubble(size: size)
                        .overlay(
                            Text(b.letter)
                                .font(.system(size: size * 0.52, weight: .black, design: .rounded))
                                .foregroundStyle(b.color)
                                .shadow(color: .white, radius: 0, x: 0, y: 2)
                        )
                        .scaleEffect(x: 1 + wobble, y: 1 - wobble)
                        .offset(x: x, y: y)
                        .opacity(opacity)
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// "Little Global Explorers" with the playful multi-colored "Global".
struct BrandTitle: View {
    let size: CGFloat
    private let globalColors: [Color] = [
        Color(hex: "#FF4D6D"), Color(hex: "#FF9F1C"), Color(hex: "#2EC4B6"),
        Color(hex: "#3D7BFF"), Color(hex: "#9B5DE5"), Color(hex: "#43AA8B"),
    ]

    var body: some View {
        VStack(spacing: -size * 0.12) {
            word("Little", color: Brand.indigo)
            HStack(spacing: 0) {
                ForEach(Array("Global".enumerated()), id: \.offset) { i, ch in
                    Text(String(ch))
                        .foregroundStyle(globalColors[i % globalColors.count])
                }
            }
            .font(.system(size: size, weight: .black, design: .rounded))
            .shadow(color: .white, radius: 0, x: 0, y: 3)
            .shadow(color: Brand.indigo.opacity(0.25), radius: 6, y: 4)
            word("Explorers", color: Brand.indigo)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Little Global Explorers")
    }

    private func word(_ text: String, color: Color) -> some View {
        Text(text)
            .font(.system(size: size * 0.82, weight: .black, design: .rounded))
            .lineLimit(1)
            .fixedSize()
            .foregroundStyle(color)
            .shadow(color: .white, radius: 0, x: 0, y: 3)
    }
}

/// A friendly earth with the app's signature googly eyes.
struct HappyGlobe: View {
    let size: CGFloat
    var lookAt: CGPoint = .zero
    var isBlinking = false

    var body: some View {
        ZStack {
            Circle()
                .fill(RadialGradient(
                    colors: [Color(hex: "#7FD3FF"), Color(hex: "#2F8CFF")],
                    center: .init(x: 0.35, y: 0.3), startRadius: 0, endRadius: size * 0.7))
            Image(systemName: "globe.europe.africa.fill")
                .resizable()
                .scaledToFit()
                .foregroundStyle(Color(hex: "#5CCB6B"), Color(hex: "#2F8CFF"))
                .symbolRenderingMode(.palette)
                .padding(size * 0.02)
                .mask(Circle())
            GooglyEyes(eyeSize: size * 0.2, lookAt: lookAt, isBlinking: isBlinking)
                .offset(y: -size * 0.04)
            // A happy open smile with a little tongue, plus rosy cheeks.
            SmileShape()
                .fill(Color(hex: "#7A1E2C"))
                .overlay(
                    Ellipse()
                        .fill(Color(hex: "#FF7A93"))
                        .frame(width: size * 0.1, height: size * 0.05)
                        .offset(y: size * 0.025)
                        .clipShape(SmileShape())
                )
                .frame(width: size * 0.2, height: size * 0.1)
                .offset(y: size * 0.16)
            HStack(spacing: size * 0.3) {
                Ellipse().fill(Color(hex: "#FF8FB1").opacity(0.6))
                Ellipse().fill(Color(hex: "#FF8FB1").opacity(0.6))
            }
            .frame(width: size * 0.54, height: size * 0.07)
            .blur(radius: size * 0.012)
            .offset(y: size * 0.17)
        }
        .frame(width: size, height: size)
        .shadow(color: Color(hex: "#2F8CFF").opacity(0.35), radius: 16, y: 8)
        .accessibilityHidden(true)
    }
}

/// A "D"-shaped open smile: flat top, round bottom.
private struct SmileShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.minX, y: rect.minY))
        p.addQuadCurve(to: CGPoint(x: rect.maxX, y: rect.minY),
                       control: CGPoint(x: rect.midX, y: rect.minY - rect.height * 0.12))
        p.addCurve(to: CGPoint(x: rect.minX, y: rect.minY),
                   control1: CGPoint(x: rect.maxX, y: rect.maxY * 1.35 - rect.minY * 0.35),
                   control2: CGPoint(x: rect.minX, y: rect.maxY * 1.35 - rect.minY * 0.35))
        p.closeSubpath()
        return p
    }
}

struct SquishButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.93 : 1)
            .animation(.spring(response: 0.25, dampingFraction: 0.55), value: configuration.isPressed)
    }
}

#Preview(traits: .landscapeLeft) {
    OnboardingView {}
        .environment(AudioGuide())
}
