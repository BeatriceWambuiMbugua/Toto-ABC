//
//  TraceCanvas.swift
//  Toto ABC
//
//  Steps 3 & 4 — the child traces the letter and creates its color.
//
//  • Waiting: the letter is nearly colorless (≈16%) with a dotted guide and a pulsing start dot.
//  • Tracing: rich color is revealed under the finger and stays. Hit-testing is forgiving,
//    strokes can be traced in any order or direction, and nothing ever resets or shows "wrong".
//  • At ~85% coverage the remaining gaps snap in and `onComplete` fires.
//

import SwiftUI

struct TraceCanvas: View {
    let letter: String
    let color: Color
    var completionThreshold: Double = 0.85
    var onFirstTouch: () -> Void = {}
    var onComplete: () -> Void

    @State private var strokes: [LetterStroke] = []
    /// covered[stroke][sample]
    @State private var covered: [[Bool]] = []
    @State private var fingerTrail: [CGPoint] = []
    @State private var lastFinger: CGPoint?
    @State private var isComplete = false
    @State private var hasTouched = false
    /// Ignore touches until the screen has finished sliding in, so the tap that
    /// opened it can never count as tracing.
    @State private var acceptsTouches = false

    var body: some View {
        GeometryReader { proxy in
            let box = TraceCanvas.letterBox(in: proxy.size)
            let lineWidth = box.height * 0.17

            ZStack {
                // 1. Quiet, nearly colorless letter.
                ChunkyLetter(strokes: strokes, box: box, lineWidth: lineWidth, color: color)
                    .opacity(0.16)
                    .background(
                        LetterPath(strokes: strokes, box: box)
                            .stroke(.white.opacity(0.55),
                                    style: StrokeStyle(lineWidth: lineWidth + 8, lineCap: .round, lineJoin: .round))
                    )

                // 2. Rich color, revealed only where the child has traced.
                ChunkyLetter(strokes: strokes, box: box, lineWidth: lineWidth, color: color)
                    .mask {
                        if isComplete {
                            Rectangle()
                        } else {
                            Canvas { context, _ in
                                let r = lineWidth * 0.8
                                for (s, stroke) in strokes.enumerated() where s < covered.count {
                                    for (i, point) in stroke.points.enumerated() where covered[s][i] {
                                        let c = map(point, into: box)
                                        context.fill(Path(ellipseIn: CGRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2)),
                                                     with: .color(.black))
                                    }
                                }
                            }
                        }
                    }
                    .animation(.easeOut(duration: 0.15), value: isComplete)

                // 3. Dotted guide + start dots (fade away once complete).
                if !isComplete {
                    TraceGuide(strokes: strokes, covered: covered, box: box, lineWidth: lineWidth)
                        .transition(.opacity)
                }

                // 4. Soft sparkle trail under the finger.
                ForEach(Array(fingerTrail.enumerated()), id: \.offset) { i, point in
                    let t = CGFloat(i + 1) / CGFloat(max(fingerTrail.count, 1))
                    Circle()
                        .fill(.white)
                        .frame(width: 6 + 14 * t, height: 6 + 14 * t)
                        .opacity(Double(t) * 0.7)
                        .blur(radius: 1)
                        .position(point)
                }
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        handleTouch(at: value.location, box: box, radius: lineWidth * 0.62)
                    }
                    .onEnded { _ in
                        lastFinger = nil
                        withAnimation(.easeOut(duration: 0.3)) { fingerTrail.removeAll() }
                    }
            )
            .onAppear { load() }
            .onChange(of: letter) { load() }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Letter \(letter)")
        .accessibilityHint("Trace the letter with your finger")
        .accessibilityAddTraits(.allowsDirectInteraction)
    }

    // MARK: - Geometry

    static func letterBox(in size: CGSize) -> CGRect {
        // Leave room so the round stroke ends (half the line width) stay inside the frame.
        let h = min(size.height, size.width / LetterStrokes.aspect) * 0.84
        let w = h * LetterStrokes.aspect
        return CGRect(x: (size.width - w) / 2, y: (size.height - h) / 2, width: w, height: h)
    }

    // MARK: - Tracing

    private func load() {
        strokes = LetterStrokes.strokes(for: letter)
        covered = strokes.map { Array(repeating: false, count: $0.points.count) }
        isComplete = false
        hasTouched = false
        fingerTrail = []
        lastFinger = nil
        acceptsTouches = false
        Task {
            try? await Task.sleep(for: .milliseconds(700))
            acceptsTouches = true
        }
    }

    private func handleTouch(at location: CGPoint, box: CGRect, radius: CGFloat) {
        guard !isComplete, acceptsTouches else { return }
        if !hasTouched {
            hasTouched = true
            onFirstTouch()
        }

        // Interpolate between touch events so fast swipes still leave a continuous trail.
        var probes = [location]
        if let last = lastFinger {
            let d = hypot(location.x - last.x, location.y - last.y)
            let steps = Int(d / (radius * 0.4))
            if steps > 0 {
                probes = (1...steps).map { i in
                    let t = CGFloat(i) / CGFloat(steps + 1)
                    return CGPoint(x: last.x + (location.x - last.x) * t, y: last.y + (location.y - last.y) * t)
                } + [location]
            }
        }
        lastFinger = location

        fingerTrail.append(location)
        if fingerTrail.count > 10 { fingerTrail.removeFirst(fingerTrail.count - 10) }

        var changed = false
        for s in strokes.indices {
            for i in strokes[s].points.indices where !covered[s][i] {
                let c = map(strokes[s].points[i], into: box)
                if probes.contains(where: { hypot($0.x - c.x, $0.y - c.y) <= radius }) {
                    covered[s][i] = true
                    changed = true
                }
            }
        }

        if changed && isTraceComplete {
            complete()
        }
    }

    /// Forgiving, but every stroke must be mostly traced — one swipe can't finish a letter.
    private var isTraceComplete: Bool {
        let everyStroke = covered.allSatisfy { stroke in
            Double(stroke.filter { $0 }.count) / Double(max(stroke.count, 1)) >= 0.7
        }
        return everyStroke && coverage >= completionThreshold
    }

    private var coverage: Double {
        let total = covered.reduce(0) { $0 + $1.count }
        let done = covered.reduce(0) { $0 + $1.filter { $0 }.count }
        return total == 0 ? 0 : Double(done) / Double(total)
    }

    private func complete() {
        withAnimation(.easeOut(duration: 0.15)) {
            covered = covered.map { $0.map { _ in true } }
            isComplete = true
            fingerTrail.removeAll()
        }
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        onComplete()
    }
}

// MARK: - Drawing helpers

func map(_ unit: CGPoint, into box: CGRect) -> CGPoint {
    CGPoint(x: box.minX + unit.x * box.width, y: box.minY + unit.y * box.height)
}

/// The center-line path of all strokes.
struct LetterPath: Shape {
    let strokes: [LetterStroke]
    let box: CGRect

    func path(in rect: CGRect) -> Path {
        var path = Path()
        for stroke in strokes {
            guard let first = stroke.points.first else { continue }
            path.move(to: map(first, into: box))
            for point in stroke.points.dropFirst() {
                path.addLine(to: map(point, into: box))
            }
        }
        return path
    }
}

/// A chunky, toy-like 3D letter: darker base, main body, and a soft top highlight.
struct ChunkyLetter: View {
    let strokes: [LetterStroke]
    let box: CGRect
    let lineWidth: CGFloat
    let color: Color

    var body: some View {
        let style = StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round)
        let path = LetterPath(strokes: strokes, box: box)

        ZStack {
            path.stroke(color.mix(with: .black, by: 0.35), style: style)
                .offset(y: lineWidth * 0.12)
            path.stroke(
                LinearGradient(colors: [color.mix(with: .white, by: 0.18), color],
                               startPoint: .top, endPoint: .bottom),
                style: style)
            path.stroke(.white.opacity(0.35),
                        style: StrokeStyle(lineWidth: lineWidth * 0.22, lineCap: .round, lineJoin: .round))
                .offset(x: -lineWidth * 0.14, y: -lineWidth * 0.2)
                .blur(radius: lineWidth * 0.04)
        }
        .compositingGroup()
        .shadow(color: .black.opacity(0.12), radius: 8, y: 6)
    }
}

/// Dotted center lines plus numbered start dots. The next untraced stroke's dot pulses.
struct TraceGuide: View {
    let strokes: [LetterStroke]
    let covered: [[Bool]]
    let box: CGRect
    let lineWidth: CGFloat

    @State private var pulse = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let dot = max(22, lineWidth * 0.42)
        let next = nextStrokeIndex

        ZStack {
            LetterPath(strokes: strokes, box: box)
                .stroke(.white.opacity(0.85),
                        style: StrokeStyle(lineWidth: max(6, lineWidth * 0.12), lineCap: .round, dash: [0.1, lineWidth * 0.32]))

            ForEach(Array(strokes.enumerated()), id: \.offset) { i, stroke in
                let isNext = i == next
                ZStack {
                    Circle().fill(isNext ? Color(hex: "#22C55E") : Brand.indigo.opacity(0.85))
                    Circle().stroke(.white, lineWidth: 3)
                    Text("\(i + 1)")
                        .font(.system(size: dot * 0.55, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                }
                .frame(width: dot, height: dot)
                .scaleEffect(isNext && pulse ? 1.25 : 1)
                .shadow(color: (isNext ? Color.green : .clear).opacity(0.45), radius: 6)
                .position(map(stroke.start, into: box))
                .opacity(isStrokeDone(i) ? 0 : 1)
                // Strokes that share a start point (e.g. A) show the next one on top.
                .zIndex(isNext ? 100 : Double(strokes.count - i))
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) { pulse = true }
        }
    }

    private func isStrokeDone(_ i: Int) -> Bool {
        guard i < covered.count, !covered[i].isEmpty else { return false }
        let done = covered[i].filter { $0 }.count
        return Double(done) / Double(covered[i].count) > 0.8
    }

    private var nextStrokeIndex: Int? {
        strokes.indices.first { !isStrokeDone($0) }
    }
}

#Preview(traits: .landscapeLeft) {
    TraceCanvas(letter: "B", color: AlphabetTheme.peach.letterColor) {}
        .padding(40)
        .background(AlphabetTheme.peach.backgroundColor)
}
