//
//  ContentView.swift
//  Toto ABC
//
//  Root of the flow: (first launch only) Parent guide → Onboarding → Explore Alphabet → Letter journey (A…Z, auto-advancing).
//

import SwiftUI

enum AppScreen: Equatable {
    case parentGuide
    case onboarding
    case exploreAlphabet
    case letters(startIndex: Int)
}

struct ContentView: View {
    @State private var screen: AppScreen = ContentView.initialScreen

    /// Debug builds can jump straight to a letter, e.g. launch argument `-startLetter K`.
    private static var initialScreen: AppScreen {
        #if DEBUG
        if let letter = UserDefaults.standard.string(forKey: "startLetter"),
           let index = LetterJourney.all.firstIndex(where: { $0.letter == letter.uppercased() }) {
            return .letters(startIndex: index)
        }
        #endif
        return ParentGuideView.shouldShow ? .parentGuide : .onboarding
    }
    @State private var audio = AudioGuide()
    @State private var progress = ProgressStore()

    var body: some View {
        #if DEBUG
        if UserDefaults.standard.bool(forKey: "sceneTour") {
            SceneTour()
        } else {
            flow
        }
        #else
        flow
        #endif
    }

    private var flow: some View {
        ZStack {
            switch screen {
            case .parentGuide:
                ParentGuideView { go(to: .onboarding) }
                    .transition(.opacity)

            case .onboarding:
                OnboardingView { go(to: .exploreAlphabet) }
                    .transition(.opacity)

            case .exploreAlphabet:
                // Pick up where the child left off (A the very first time).
                ExploreAlphabetView { go(to: .letters(startIndex: progress.currentIndex)) }
                    .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .opacity))

            case .letters(let startIndex):
                LetterJourneyView(
                    startIndex: startIndex,
                    onClose: { go(to: .onboarding) },
                    onFinishedAlphabet: { go(to: .onboarding) }
                )
                .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .opacity))
            }
        }
        .environment(audio)
        .environment(progress)
        .statusBarHidden()
        .persistentSystemOverlays(.hidden)
    }

    private func go(to next: AppScreen) {
        withAnimation(.easeInOut(duration: 0.5)) { screen = next }
    }
}

#if DEBUG
/// Debug only (launch argument `-sceneTour YES`): shows every letter's background and
/// country reveal in turn, so all artwork can be checked without tracing A–Z.
private struct SceneTour: View {
    @State private var index = 0
    @State private var showScene = false

    var body: some View {
        let journey = LetterJourney.all[index]
        ZStack {
            PastelBackground(asset: journey.backgroundAsset, fallback: journey.theme.backgroundColor)
            if showScene {
                CountryRevealView(journey: journey).id(journey.id)
            }
        }
        .statusBarHidden()
        .task {
            while true {
                showScene = false
                try? await Task.sleep(for: .milliseconds(700))
                showScene = true
                try? await Task.sleep(for: .milliseconds(1300))
                index = (index + 1) % LetterJourney.all.count
            }
        }
    }
}
#endif

/// Full-bleed pastel background shared by every screen.
///
/// The background artwork is portrait, but the app is landscape. Filling the screen
/// with it as-is cut away about three quarters of it, including the clouds and stars
/// around the edges. Portrait artwork is therefore turned a quarter turn so its
/// decorated frame lines up with the landscape screen and only a thin strip is trimmed.
struct PastelBackground: View {
    let asset: String
    let fallback: Color

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let isPortraitArt = (UIImage(named: asset)?.size).map { $0.height > $0.width } ?? false

            fallback
                .overlay {
                    if isPortraitArt {
                        Image(asset)
                            .resizable()
                            .scaledToFill()
                            // Lay it out in the rotated frame, then turn it to fit the screen.
                            .frame(width: size.height, height: size.width)
                            .clipped()
                            .rotationEffect(.degrees(90))
                            .frame(width: size.width, height: size.height)
                    } else {
                        Image(asset)
                            .resizable()
                            .scaledToFill()
                            .frame(width: size.width, height: size.height)
                    }
                }
                .clipped()
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

#Preview(traits: .landscapeLeft) {
    ContentView()
}
