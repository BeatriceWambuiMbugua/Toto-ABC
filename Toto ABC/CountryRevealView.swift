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
                // Show the whole picture whatever its shape. When the art is only slightly
                // off the screen's shape (e.g. 4:3 iPad art on the wider 11" iPad), fill the
                // screen instead and trim a thin strip, so there are no soft bands at the edges.
                let fit = min(size.width / art.size.width, size.height / art.size.height)
                let fill = max(size.width / art.size.width, size.height / art.size.height)
                let scale = 1 - fit / fill <= 0.1 ? fill : fit
                let picture = CGSize(width: art.size.width * scale, height: art.size.height * scale)
                // True only where the picture is trimmed to fill the screen (the 11" iPad).
                // iPhone and 13" iPad art matches their screens, so they keep the original title.
                let trimmed = scale == fill && 1 - fit / fill > 0.01
                // On the trimmed screen the top of the sky is cut away, so the title is a bit
                // smaller and sits lower, clear of the top edge and level with the buttons.
                let titleSize = trimmed ? h * 0.11 : h * 0.13
                let titleY = trimmed ? h * 0.075 + titleSize * 0.7 : h * 0.05 + titleSize * 0.65
                // Centered at the top, in the sky between the flag (left) and the animal (right).
                let titleX = size.width / 2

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
                        // A soft edge only where the picture leaves bands around it.
                        .shadow(color: .black.opacity(scale == fit ? 0.18 : 0), radius: 14)

                    CountryTitle(journey: journey, size: titleSize)
                        .fixedSize()
                        .position(x: titleX, y: titleY)
                        .scaleEffect(titleIn ? 1 : 0.5)
                        .opacity(titleIn ? 1 : 0)
                }
                .frame(width: size.width, height: size.height)
                .clipped()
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

        let firstText = Text(first).foregroundStyle(journey.theme.titleHighlight)
        let restText = Text(rest).foregroundStyle(Brand.indigo)
        Text("\(firstText)\(restText)")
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
