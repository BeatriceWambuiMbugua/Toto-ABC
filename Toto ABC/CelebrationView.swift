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

    private var eye: some View {
        ZStack {
            Circle()
                .fill(.white)
                .overlay(Circle().stroke(Color.black.opacity(0.85), lineWidth: max(2, eyeSize * 0.06)))
            Circle()
                .fill(Color(hex: "#1A1033"))
                .frame(width: eyeSize * 0.5, height: eyeSize * 0.5)
                .overlay(
                    Circle().fill(.white)
                        .frame(width: eyeSize * 0.15, height: eyeSize * 0.15)
                        .offset(x: -eyeSize * 0.08, y: -eyeSize * 0.08)
                )
                .offset(x: lookAt.x * eyeSize * 0.2, y: lookAt.y * eyeSize * 0.2)
        }
        .frame(width: eyeSize, height: eyeSize)
        .scaleEffect(x: 1, y: isBlinking ? 0.08 : 1)
        .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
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
    var duration: Double = 1.3

    // Created once, up front, so the very first frame already has confetti to draw.
    @State private var start = Date()
    @State private var pieces = FlagConfetti.makePieces()

    private static func makePieces() -> [Piece] {
        (0..<70).map { i in
            Piece(
                angle: Double.random(in: -Double.pi * 0.95 ... -Double.pi * 0.05),
                speed: Double.random(in: 260...620),
                spin: Double.random(in: -9...9),
                size: i % 3 == 0 ? CGSize(width: 12, height: 12) : CGSize(width: 16, height: 9),
                colorIndex: i,
                isStripe: i % 3 != 0
            )
        }
    }

    struct Piece {
        let angle: Double
        let speed: Double
        let spin: Double
        let size: CGSize
        let colorIndex: Int
        let isStripe: Bool // a tiny flag-ish stripe vs. a round dot
    }

    var body: some View {
        let pieces = pieces
        let start = start

        return TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSince(start)
            Canvas { context, _ in
                guard t < duration else { return }
                let fade = max(0, 1 - t / duration)
                for piece in pieces {
                    let vx = cos(piece.angle) * piece.speed
                    let vy = sin(piece.angle) * piece.speed
                    let x = origin.x + vx * t
                    let y = origin.y + vy * t + 520 * t * t // gravity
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
