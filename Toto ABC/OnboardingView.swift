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

    var body: some View {
        GeometryReader { proxy in
            let h = proxy.size.height

            ZStack {
                PastelBackground(asset: "bgPastelLavender", fallback: AlphabetTheme.lavender.backgroundColor)

                HStack(spacing: h * 0.08) {
                    VStack(spacing: h * 0.06) {
                        BrandTitle(size: h * 0.15)

                        Button(action: onStart) {
                            Text("Start")
                                .font(.system(size: h * 0.085, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .padding(.horizontal, h * 0.14)
                                .padding(.vertical, h * 0.04)
                                .background(
                                    Capsule()
                                        .fill(LinearGradient(
                                            colors: [Color(hex: "#7B4DFF"), Brand.purple],
                                            startPoint: .top, endPoint: .bottom))
                                )
                                .overlay(Capsule().stroke(.white.opacity(0.6), lineWidth: 3))
                                .shadow(color: Brand.purple.opacity(0.4), radius: 10, y: 6)
                        }
                        .buttonStyle(SquishButtonStyle())
                        .accessibilityHint("Begin exploring the alphabet")
                    }

                    ZStack {
                        HappyGlobe(size: h * 0.5)
                        Image(systemName: "airplane")
                            .font(.system(size: h * 0.1, weight: .bold))
                            .foregroundStyle(Color(hex: "#3D7BFF"))
                            .rotationEffect(.degrees(-25))
                            .offset(x: h * 0.3, y: -h * 0.2)
                            .offset(y: float ? -6 : 6)
                    }
                    .offset(y: float ? -8 : 8)
                }
            }
        }
        .onAppear {
            audio.play("audioWelcome", saying: "Little Global Explorers!")
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) { float = true }
        }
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
            .foregroundStyle(color)
            .shadow(color: .white, radius: 0, x: 0, y: 3)
    }
}

/// A friendly earth with the app's signature googly eyes.
struct HappyGlobe: View {
    let size: CGFloat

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
            GooglyEyes(eyeSize: size * 0.2, lookAt: .zero)
                .offset(y: -size * 0.04)
            Capsule()
                .fill(Color(hex: "#7A1E2C"))
                .frame(width: size * 0.16, height: size * 0.08)
                .offset(y: size * 0.14)
        }
        .frame(width: size, height: size)
        .shadow(color: Color(hex: "#2F8CFF").opacity(0.35), radius: 16, y: 8)
        .accessibilityHidden(true)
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
