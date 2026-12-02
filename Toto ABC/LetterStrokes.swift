//
//  LetterStrokes.swift
//  Toto ABC
//
//  Center-line stroke definitions for every uppercase letter.
//
//  Points live in a unit box: x and y run 0…1, y = 0 is the top. The box is drawn
//  at `LetterStrokes.aspect` (width ÷ height). The same strokes are used to draw
//  the chunky letter, the dotted guide and the tracing hit-test, so they always line up.
//

import CoreGraphics
import Foundation

struct LetterStroke {
    /// Densely sampled points in unit-box coordinates, in writing direction.
    let points: [CGPoint]
    var start: CGPoint { points.first ?? .zero }
}

enum LetterStrokes {
    static let aspect: CGFloat = 0.82
    /// Spacing between hit-test samples along a stroke, in unit-box units.
    static let sampleSpacing: CGFloat = 0.025

    static func strokes(for letter: String) -> [LetterStroke] {
        let raw = definitions[letter.uppercased()] ?? definitions["A"]!
        return raw.map { LetterStroke(points: resample($0)) }
    }

    // MARK: - Building blocks

    private typealias Segment = [CGPoint]

    private static func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }

    /// Points on an ellipse. Angles in degrees, y-down: -90 is the top, 0 the right,
    /// 90 the bottom. Going from a larger to a smaller angle runs counter-clockwise.
    private static func arc(
        _ cx: CGFloat, _ cy: CGFloat, rx: CGFloat, ry: CGFloat,
        from start: CGFloat, to end: CGFloat
    ) -> Segment {
        let steps = max(8, Int(abs(end - start) / 6))
        return (0...steps).map { i in
            let t = start + (end - start) * CGFloat(i) / CGFloat(steps)
            let r = t * .pi / 180
            return p(cx + rx * cos(r), cy + ry * sin(r))
        }
    }

    /// Samples spaced exactly evenly along the whole stroke — across corners and curves
    /// alike, right up to its end — so the guide dots and the handle's pace stay even.
    private static func resample(_ points: [CGPoint]) -> [CGPoint] {
        guard points.count > 1 else { return points }
        var cumulative: [CGFloat] = [0]
        for (a, b) in zip(points, points.dropFirst()) {
            cumulative.append(cumulative[cumulative.count - 1] + hypot(b.x - a.x, b.y - a.y))
        }
        let total = cumulative[cumulative.count - 1]
        guard total > 0 else { return [points[0]] }
        let count = max(1, Int((total / sampleSpacing).rounded()))

        var result: [CGPoint] = []
        result.reserveCapacity(count + 1)
        var segment = 0
        for k in 0...count {
            let distance = total * CGFloat(k) / CGFloat(count)
            while segment < points.count - 2 && cumulative[segment + 1] < distance { segment += 1 }
            let length = cumulative[segment + 1] - cumulative[segment]
            let t = length > 0 ? (distance - cumulative[segment]) / length : 0
            let a = points[segment], b = points[segment + 1]
            result.append(p(a.x + (b.x - a.x) * t, a.y + (b.y - a.y) * t))
        }
        return result
    }

    // MARK: - A–Z

    private static let definitions: [String: [Segment]] = [
        "A": [
            [p(0.5, 0.05), p(0.1, 0.95)],
            [p(0.5, 0.05), p(0.9, 0.95)],
            [p(0.27, 0.64), p(0.73, 0.64)],
        ],
        "B": [
            [p(0.2, 0.05), p(0.2, 0.95)],
            [p(0.2, 0.05)] + arc(0.52, 0.27, rx: 0.26, ry: 0.22, from: -90, to: 90) + [p(0.2, 0.49)],
            [p(0.2, 0.49)] + arc(0.56, 0.72, rx: 0.28, ry: 0.23, from: -90, to: 90) + [p(0.2, 0.95)],
        ],
        "C": [
            arc(0.54, 0.5, rx: 0.4, ry: 0.45, from: -40, to: -320),
        ],
        "D": [
            [p(0.2, 0.05), p(0.2, 0.95)],
            [p(0.2, 0.05)] + arc(0.42, 0.5, rx: 0.42, ry: 0.45, from: -90, to: 90) + [p(0.2, 0.95)],
        ],
        "E": [
            [p(0.22, 0.05), p(0.22, 0.95)],
            [p(0.22, 0.05), p(0.8, 0.05)],
            [p(0.22, 0.5), p(0.7, 0.5)],
            [p(0.22, 0.95), p(0.8, 0.95)],
        ],
        "F": [
            [p(0.24, 0.05), p(0.24, 0.95)],
            [p(0.24, 0.05), p(0.82, 0.05)],
            [p(0.24, 0.5), p(0.72, 0.5)],
        ],
        "G": [
            arc(0.52, 0.5, rx: 0.42, ry: 0.45, from: -40, to: -360),
            [p(0.58, 0.5), p(0.94, 0.5)],
        ],
        "H": [
            [p(0.18, 0.05), p(0.18, 0.95)],
            [p(0.82, 0.05), p(0.82, 0.95)],
            [p(0.18, 0.5), p(0.82, 0.5)],
        ],
        "I": [
            [p(0.5, 0.05), p(0.5, 0.95)],
            [p(0.24, 0.05), p(0.76, 0.05)],
            [p(0.24, 0.95), p(0.76, 0.95)],
        ],
        "J": [
            [p(0.68, 0.05), p(0.68, 0.66)] + arc(0.44, 0.66, rx: 0.24, ry: 0.29, from: 0, to: 180),
            [p(0.36, 0.05), p(0.9, 0.05)],
        ],
        "K": [
            [p(0.2, 0.05), p(0.2, 0.95)],
            [p(0.82, 0.05), p(0.2, 0.58)],
            [p(0.4, 0.42), p(0.84, 0.95)],
        ],
        "L": [
            [p(0.24, 0.05), p(0.24, 0.95), p(0.82, 0.95)],
        ],
        "M": [
            [p(0.1, 0.95), p(0.1, 0.05)],
            [p(0.1, 0.05), p(0.5, 0.62), p(0.9, 0.05)],
            [p(0.9, 0.05), p(0.9, 0.95)],
        ],
        "N": [
            [p(0.16, 0.95), p(0.16, 0.05)],
            [p(0.16, 0.05), p(0.84, 0.95)],
            [p(0.84, 0.95), p(0.84, 0.05)],
        ],
        "O": [
            arc(0.5, 0.5, rx: 0.41, ry: 0.45, from: -90, to: -450),
        ],
        "P": [
            [p(0.22, 0.05), p(0.22, 0.95)],
            [p(0.22, 0.05)] + arc(0.52, 0.3, rx: 0.3, ry: 0.25, from: -90, to: 90) + [p(0.22, 0.55)],
        ],
        "Q": [
            arc(0.5, 0.48, rx: 0.41, ry: 0.43, from: -90, to: -450),
            [p(0.58, 0.68), p(0.92, 0.97)],
        ],
        "R": [
            [p(0.22, 0.05), p(0.22, 0.95)],
            [p(0.22, 0.05)] + arc(0.52, 0.3, rx: 0.3, ry: 0.25, from: -90, to: 90) + [p(0.22, 0.55)],
            [p(0.48, 0.55), p(0.84, 0.95)],
        ],
        "S": [
            arc(0.5, 0.28, rx: 0.32, ry: 0.23, from: -25, to: -270)
                + arc(0.5, 0.735, rx: 0.34, ry: 0.225, from: -90, to: 155),
        ],
        "T": [
            [p(0.1, 0.05), p(0.9, 0.05)],
            [p(0.5, 0.05), p(0.5, 0.95)],
        ],
        "U": [
            [p(0.18, 0.05), p(0.18, 0.6)]
                + arc(0.5, 0.6, rx: 0.32, ry: 0.35, from: 180, to: 0)
                + [p(0.82, 0.05)],
        ],
        "V": [
            [p(0.1, 0.05), p(0.5, 0.95)],
            [p(0.5, 0.95), p(0.9, 0.05)],
        ],
        "W": [
            [p(0.04, 0.05), p(0.27, 0.95), p(0.5, 0.35)],
            [p(0.5, 0.35), p(0.73, 0.95), p(0.96, 0.05)],
        ],
        "X": [
            [p(0.14, 0.05), p(0.86, 0.95)],
            [p(0.86, 0.05), p(0.14, 0.95)],
        ],
        "Y": [
            [p(0.12, 0.05), p(0.5, 0.5)],
            [p(0.88, 0.05), p(0.5, 0.5)],
            [p(0.5, 0.5), p(0.5, 0.95)],
        ],
        "Z": [
            [p(0.14, 0.05), p(0.86, 0.05), p(0.14, 0.95), p(0.86, 0.95)],
        ],
    ]
}
