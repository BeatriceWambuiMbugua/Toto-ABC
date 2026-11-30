//
//  CountryRevealView.swift
//  Toto ABC
//
//  Step 6 — the full landscape country scene with minimal text.
//  Letters without scene artwork yet get a simple placeholder in the flag colors,
//  and switch to the real art automatically once `scene<Letter><Country>` is added.
//

import SwiftUI

struct CountryRevealView: View {
    let journey: LetterJourney

    @State private var titleIn = false

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let h = size.height

            if let art = UIImage(named: journey.sceneAsset) {
                // Show the whole picture — nothing cropped — whatever its shape.
                let scale = min(size.width / art.size.width, size.height / art.size.height)
                let picture = CGSize(width: art.size.width * scale, height: art.size.height * scale)
                let pictureMinX = (size.width - picture.width) / 2
                let titleSize = h * 0.13
                // Flags sit on the left of every scene, so the name goes to the right of
                // centre, in the sky above the animal. X has no flag and a longer phrase.
                let titleX = journey.isExplorerSpecial
                    ? size.width / 2
                    : pictureMinX + picture.width * 0.66

                ZStack {
                    // Any space the picture doesn't cover is filled with a soft, blurred
                    // copy of the same scene instead of a hard edge.
                    Image(journey.sceneAsset)
                        .resizable()
                        .scaledToFill()
                        .frame(width: size.width, height: size.height)
                        .blur(radius: 28)
                        .overlay(Color.white.opacity(0.18))
                        .clipped()

                    Image(journey.sceneAsset)
                        .resizable()
                        .scaledToFit()
                        .frame(width: picture.width, height: picture.height)
                        .shadow(color: .black.opacity(0.18), radius: 14)

                    CountryTitle(journey: journey, size: titleSize)
                        .fixedSize()
                        .position(x: titleX, y: h * 0.05 + titleSize * 0.65)
                        .scaleEffect(titleIn ? 1 : 0.5)
                        .opacity(titleIn ? 1 : 0)
                }
                .frame(width: size.width, height: size.height)
                .accessibilityHidden(true)
            } else {
                ZStack(alignment: .top) {
                    PlaceholderScene(journey: journey, height: h)
                    CountryTitle(journey: journey, size: h * 0.15)
                        .padding(.top, h * 0.06)
                        .scaleEffect(titleIn ? 1 : 0.5)
                        .opacity(titleIn ? 1 : 0)
                }
            }
        }
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6).delay(0.15)) { titleIn = true }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(journey.revealPhrase)
    }
}

/// The country name, with its first letter in the letter's rich color.
struct CountryTitle: View {
    let journey: LetterJourney
    let size: CGFloat

    var body: some View {
        let name = journey.isExplorerSpecial ? "X marks the spot!" : journey.country
        let first = String(name.prefix(1))
        let rest = String(name.dropFirst())

        (Text(first).foregroundStyle(journey.letterColor) + Text(rest).foregroundStyle(Brand.indigo))
            .font(.system(size: journey.isExplorerSpecial ? size * 0.75 : size, weight: .black, design: .rounded))
            .padding(.horizontal, size * 0.4)
            .padding(.vertical, size * 0.08)
            .background(.white.opacity(0.85), in: Capsule())
            .shadow(color: .black.opacity(0.15), radius: 10, y: 5)
    }
}

/// Stand-in until real scene artwork exists for this letter.
private struct PlaceholderScene: View {
    let journey: LetterJourney
    let height: CGFloat

    var body: some View {
        ZStack {
            PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)

            HStack(spacing: height * 0.12) {
                // A waving banner in the flag's colors.
                HStack(spacing: 0) {
                    ForEach(Array(journey.flagColors.prefix(4).enumerated()), id: \.offset) { _, color in
                        color
                    }
                }
                .frame(width: height * 0.5, height: height * 0.32)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(.white, lineWidth: 4))
                .rotationEffect(.degrees(-6))
                .shadow(color: .black.opacity(0.15), radius: 8, y: 6)

                Image(systemName: journey.isExplorerSpecial ? "map.fill" : "globe.americas.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(height: height * 0.42)
                    .foregroundStyle(journey.letterColor, journey.letterColor.opacity(0.4))
                    .symbolRenderingMode(.palette)
            }
            .padding(.top, height * 0.2)
        }
    }
}
