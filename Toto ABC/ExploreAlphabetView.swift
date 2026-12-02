//
//  ExploreAlphabetView.swift
//  Toto ABC
//
//  Step 2 — a single playful ABC card. Tapping it picks up the journey where the child
//  left off (A the first time). A small grown-up control in the corner restarts from A.
//

import SwiftUI

struct ExploreAlphabetView: View {
    var onBegin: () -> Void

    @Environment(AudioGuide.self) private var audio
    @Environment(ProgressStore.self) private var progress
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var bob = false
    @State private var appeared = false

    var body: some View {
        GeometryReader { proxy in
            let h = proxy.size.height
            let cardW = h * 1.05
            let cardH = h * 0.7

            ZStack {
                PastelBackground(asset: "bgPastelLavender", fallback: AlphabetTheme.lavender.backgroundColor)

                Button(action: onBegin) {
                    ZStack {
                        // Card depth
                        RoundedRectangle(cornerRadius: h * 0.08)
                            .fill(Color(hex: "#E8C9A0"))
                            .offset(y: h * 0.03)
                        RoundedRectangle(cornerRadius: h * 0.08)
                            .fill(LinearGradient(
                                colors: [Color(hex: "#FFF8EC"), Color(hex: "#FBE7CC")],
                                startPoint: .topLeading, endPoint: .bottomTrailing))
                            .overlay(
                                RoundedRectangle(cornerRadius: h * 0.08)
                                    .stroke(.white.opacity(0.8), lineWidth: 4)
                            )

                        VStack(spacing: h * 0.01) {
                            HStack(spacing: -h * 0.02) {
                                bubbleLetter("A", color: Color(hex: "#FF3B4E"), size: h * 0.3, tilt: -10)
                                bubbleLetter("B", color: Color(hex: "#FFAA1C"), size: h * 0.3, tilt: 4)
                                bubbleLetter("C", color: Color(hex: "#2F8CFF"), size: h * 0.3, tilt: 10)
                            }
                            Text("Let's explore!")
                                .font(.system(size: h * 0.075, weight: .heavy, design: .rounded))
                                .foregroundStyle(Brand.indigo)
                                .rotationEffect(.degrees(-4))
                        }
                    }
                    .frame(width: cardW, height: cardH)
                    .shadow(color: Brand.indigo.opacity(0.25), radius: 18, y: 12)
                }
                .buttonStyle(SquishButtonStyle())
                .rotationEffect(.degrees(-6))
                .offset(y: bob ? -6 : 6)
                .scaleEffect(appeared ? 1 : 0.6)
                .opacity(appeared ? 1 : 0)
                .accessibilityLabel("A B C. Let's explore!")
                .accessibilityHint("Start with the letter \(LetterJourney.all[progress.currentIndex].letter)")

                TapHint()
                    .frame(width: h * 0.16, height: h * 0.16)
                    .offset(x: cardW * 0.42, y: cardH * 0.4)
                    .opacity(appeared ? 1 : 0)
            }
            // Only worth showing once there is somewhere other than A to come back to.
            .overlay(alignment: .topTrailing) {
                if progress.currentIndex > 0 {
                    ParentRestartButton(size: h * 0.11) { progress.startOver() }
                        .padding(h * 0.05)
                        .opacity(appeared ? 1 : 0)
                }
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.55, dampingFraction: 0.6)) { appeared = true }
            audio.play("audioLetsExplore", saying: "Let's explore!")
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) { bob = true }
        }
    }

    private func bubbleLetter(_ text: String, color: Color, size: CGFloat, tilt: Double) -> some View {
        Text(text)
            .font(.system(size: size, weight: .black, design: .rounded))
            .foregroundStyle(color)
            .shadow(color: color.mix(with: .black, by: 0.35), radius: 0, x: 0, y: size * 0.04)
            .shadow(color: .black.opacity(0.15), radius: 6, y: size * 0.06)
            .rotationEffect(.degrees(tilt))
    }
}

/// Grown-up control to start again from A.
///
/// Two gates keep little fingers out: it has to be held for two seconds (a ring fills up
/// while holding), and then the choice is confirmed in a written dialog a three-year-old
/// can't read. A quick tap does nothing.
struct ParentRestartButton: View {
    let size: CGFloat
    var onRestart: () -> Void

    @State private var holding = false
    @State private var askToConfirm = false
    private let holdTime = 2.0

    var body: some View {
        ZStack {
            Circle().fill(.white.opacity(0.55))
            Circle()
                .trim(from: 0, to: holding ? 1 : 0)
                .stroke(Brand.indigo, style: StrokeStyle(lineWidth: size * 0.08, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .padding(size * 0.04)
            Image(systemName: "arrow.counterclockwise")
                .font(.system(size: size * 0.42, weight: .bold, design: .rounded))
                .foregroundStyle(Brand.indigo.opacity(0.7))
        }
        .frame(width: size, height: size)
        .contentShape(Circle())
        .onLongPressGesture(minimumDuration: holdTime) {
            holding = false
            UINotificationFeedbackGenerator().notificationOccurred(.warning)
            askToConfirm = true
        } onPressingChanged: { pressing in
            withAnimation(pressing ? .linear(duration: holdTime) : .easeOut(duration: 0.2)) {
                holding = pressing
            }
        }
        .confirmationDialog("Start again from A?", isPresented: $askToConfirm, titleVisibility: .visible) {
            Button("Start from A") { onRestart() }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("The next journey will begin at the letter A.")
        }
        .accessibilityLabel("For grown-ups: start again from A")
        .accessibilityHint("Touch and hold for two seconds")
        .accessibilityAction(named: "Start again from A") { askToConfirm = true }
    }
}

/// A gently tapping hand that says "touch here" without words.
struct TapHint: View {
    @State private var press = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Image(systemName: "hand.point.up.left.fill")
            .resizable()
            .scaledToFit()
            .foregroundStyle(Color(hex: "#FFD7B0"))
            .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
            .scaleEffect(press ? 0.88 : 1)
            .offset(x: press ? -4 : 0, y: press ? -4 : 0)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
            .onAppear {
                guard !reduceMotion else { return }
                withAnimation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true)) { press = true }
            }
    }
}

#Preview(traits: .landscapeLeft) {
    ExploreAlphabetView {}
        .environment(AudioGuide())
        .environment(ProgressStore())
}
