//
//  CelebrationView.swift
//  Toto ABC
//
//  Step 5 pieces — googly eyes (the signature "my letter wakes up" moment) and
//  short, subtle confetti in the country's flag colors.
//

import SwiftUI

// MARK: - Googly eyes

struct GooglyEyes: View {
    let eyeSize: CGFloat
    /// -1…1 on each axis: where the pupils look.
    var lookAt: CGPoint = .zero
    var isBlinking: Bool = false

    var body: some View {
        HStack(spacing: eyeSize * 0.08) {
            eye
            eye
        }
        .accessibilityHidden(true)
    }

    /// A borderless, glossy eyeball: shaded like a little sphere, with a soft shadow
    /// underneath and a shiny pupil, so it reads as round rather than flat.
    private var eye: some View {
        let pupil = eyeSize * 0.5
        return ZStack {
            // Eyeball — bright where the light hits (top-left), softly shaded toward the edge.
            Circle()
                .fill(RadialGradient(
                    colors: [.white, Color(hex: "#F3F1F8"), Color(hex: "#D6D2E2")],
                    center: UnitPoint(x: 0.36, y: 0.3),
                    startRadius: 0,
                    endRadius: eyeSize * 0.68))
            // A gentle inner shade along the bottom edge for extra depth.
            Circle()
                .fill(LinearGradient(colors: [.clear, Color(hex: "#2A1B47").opacity(0.12)],
                                     startPoint: .center, endPoint: .bottom))

            // Pupil — deep and rounded, with a big shine and a small sparkle.
            Circle()
                .fill(RadialGradient(
                    colors: [Color(hex: "#3A2A5E"), Color(hex: "#120A24")],
                    center: UnitPoint(x: 0.4, y: 0.35),
                    startRadius: 0,
                    endRadius: pupil * 0.6))
                .frame(width: pupil, height: pupil)
                .overlay(
                    Ellipse().fill(.white.opacity(0.95))
                        .frame(width: pupil * 0.36, height: pupil * 0.3)
                        .offset(x: -pupil * 0.16, y: -pupil * 0.18)
                )
                .overlay(
                    Circle().fill(.white.opacity(0.7))
                        .frame(width: pupil * 0.13, height: pupil * 0.13)
                        .offset(x: pupil * 0.17, y: pupil * 0.17)
                )
                .offset(x: lookAt.x * eyeSize * 0.2, y: lookAt.y * eyeSize * 0.2)

            // Glassy gloss across the top of the eyeball.
            Ellipse()
                .fill(LinearGradient(colors: [.white.opacity(0.75), .white.opacity(0)],
                                     startPoint: .top, endPoint: .bottom))
                .frame(width: eyeSize * 0.56, height: eyeSize * 0.3)
                .offset(x: -eyeSize * 0.06, y: -eyeSize * 0.24)
                .blendMode(.screen)
        }
        .frame(width: eyeSize, height: eyeSize)
        .clipShape(Circle())
        .scaleEffect(x: 1, y: isBlinking ? 0.08 : 1)
        // Soft contact shadow so the eye sits on the letter instead of a hard outline.
        .shadow(color: Color(hex: "#1A1033").opacity(0.28), radius: eyeSize * 0.07, x: 0, y: eyeSize * 0.06)
    }
}

extension LetterJourney {
    /// Where the eyes sit on the dynamically drawn letter (unit-box coordinates),
    /// chosen so they rest on a stroke rather than float in a hole.
    var eyeAnchor: CGPoint {
        switch letter {
        case "A": CGPoint(x: 0.5, y: 0.32)
        case "B", "D": CGPoint(x: 0.45, y: 0.1)
        case "C", "G": CGPoint(x: 0.48, y: 0.08)
        case "E", "F", "I", "T", "Z": CGPoint(x: 0.5, y: 0.05)
        case "J": CGPoint(x: 0.63, y: 0.05)
        case "H", "N", "X", "Y": CGPoint(x: 0.5, y: 0.5)
        case "K": CGPoint(x: 0.36, y: 0.5)
        case "L": CGPoint(x: 0.3, y: 0.22)
        case "M": CGPoint(x: 0.5, y: 0.5)
        case "O", "Q", "S": CGPoint(x: 0.5, y: 0.06)
        case "P", "R": CGPoint(x: 0.48, y: 0.05)
        case "U": CGPoint(x: 0.5, y: 0.94)
        case "V": CGPoint(x: 0.5, y: 0.78)
        case "W": CGPoint(x: 0.5, y: 0.42)
        default: CGPoint(x: 0.5, y: 0.3)
        }
    }
}

// MARK: - Flag confetti

struct FlagConfetti: View {
    let colors: [Color]
    let origin: CGPoint
    var duration: Double = 1.9

    // Created once, up front, so the very first frame already has confetti to draw.
    @State private var start = Date()
    @State private var pieces = FlagConfetti.makePieces()

    /// Where a piece is launched from.
    enum Source { case letter, leftCannon, rightCannon }

    struct Piece {
        let source: Source
        let delay: Double
        let angle: Double
        let speed: Double
        let spin: Double
        let size: CGSize
        let colorIndex: Int
        let isStripe: Bool // a tiny flag-ish stripe vs. a round dot
        let flutter: Double // phase of the gentle side-to-side sway while falling
    }

    private static func makePieces() -> [Piece] {
        var pieces: [Piece] = []
        func piece(_ i: Int, _ source: Source, delay: Double, angle: ClosedRange<Double>, speed: ClosedRange<Double>) -> Piece {
            Piece(
                source: source,
                delay: delay,
                angle: Double.random(in: angle),
                speed: Double.random(in: speed),
                spin: Double.random(in: -10...10),
                size: i % 3 == 0 ? CGSize(width: 13, height: 13) : CGSize(width: 18, height: 10),
                colorIndex: i,
                isStripe: i % 3 != 0,
                flutter: Double.random(in: 0...(2 * .pi))
            )
        }
        // A big burst from the letter…
        for i in 0..<110 {
            pieces.append(piece(i, .letter, delay: 0, angle: -Double.pi * 0.97 ... -Double.pi * 0.03, speed: 240...680))
        }
        // …then two cannons firing up from the bottom corners, a beat later.
        for i in 0..<38 {
            // Staggered launches so each cannon streams out rather than flying as one clump.
            pieces.append(piece(i, .leftCannon, delay: Double.random(in: 0.1...0.4), angle: -Double.pi * 0.44 ... -Double.pi * 0.26, speed: 540...880))
            pieces.append(piece(i + 1, .rightCannon, delay: Double.random(in: 0.1...0.4), angle: -Double.pi * 0.74 ... -Double.pi * 0.56, speed: 540...880))
        }
        return pieces
    }

    var body: some View {
        let pieces = pieces
        let start = start
        let origin = origin
        let colors = colors
        let duration = duration

        return TimelineView(.animation) { timeline in
            let now = timeline.date.timeIntervalSince(start)
            Canvas { context, size in
                guard now < duration + 0.2 else { return }
                for piece in pieces {
                    let t = now - piece.delay
                    guard t > 0 else { continue }
                    let launch: CGPoint = switch piece.source {
                    case .letter: origin
                    case .leftCannon: CGPoint(x: size.width * 0.08, y: size.height + 12)
                    case .rightCannon: CGPoint(x: size.width * 0.92, y: size.height + 12)
                    }
                    let vx = cos(piece.angle) * piece.speed
                    let vy = sin(piece.angle) * piece.speed
                    let sway = sin(t * 9 + piece.flutter) * 7 * min(1, t * 2)
                    let x = launch.x + vx * t + sway
                    let y = launch.y + vy * t + 560 * t * t // gravity
                    // Full strength for most of the flight, then a quick fade.
                    let fade = max(0, min(1, (duration - t) / (duration * 0.35)))
                    var ctx = context
                    ctx.opacity = fade
                    ctx.translateBy(x: x, y: y)
                    ctx.rotate(by: .radians(piece.spin * t))
                    let rect = CGRect(x: -piece.size.width / 2, y: -piece.size.height / 2,
                                      width: piece.size.width, height: piece.size.height)
                    let color = colors.isEmpty ? .pink : colors[piece.colorIndex % colors.count]
                    let shape = piece.isStripe
                        ? Path(roundedRect: rect, cornerRadius: 2)
                        : Path(ellipseIn: rect)
                    ctx.fill(shape, with: .color(color))
                    // White pieces need an edge to stay visible on pastel backgrounds.
                    ctx.stroke(shape, with: .color(.black.opacity(0.08)), lineWidth: 1)
                }
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}
