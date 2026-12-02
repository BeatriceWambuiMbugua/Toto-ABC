//
//  TraceCanvas.swift
//  Toto ABC
//
//  Steps 3 & 4 — the child traces the letter and creates its color.
//
//  Calm, systematic "follow the handle" tracing, paced for children aged 5 and under:
//  • The letter is one flat, soft tone — no 3D shading, outlines or shadows.
//  • Strokes are traced one at a time, in writing order. Only the current stroke shows
//    its dotted guide: evenly spaced dots that stay in place and disappear under the
//    handle as it passes.
//  • Show, then do: each new stroke begins with a soft "ghost" handle gliding slowly along
//    the path to demonstrate it, repeating until the child starts.
//  • A white handle with a green arrow follows the finger smoothly along the stroke and
//    color fills behind it as one ribbon. Only very fast swipes are gently slowed down.
//  • Gentle haptics: a soft bump on picking up the handle, a light tick for every dot
//    passed, a firmer bump at the end of each stroke and a success buzz when done.
//  • Forgiving: nothing fails, resets or says "wrong".
//

import SwiftUI
import UIKit

/// Pacing for young children — tune these through testing.
enum TracePacing {
    /// Top speed of the handle, in path samples per second (one sample ≈ 2.5% of the
    /// letter's height). Normal tracing never reaches it; only fast swipes are slowed.
    static let maxSpeed: Double = 36
    /// How far ahead of the handle (in samples) the finger may lead before the handle
    /// stops and waits for the child to come back to it.
    static let leash: Double = 16
    /// Breather after finishing a stroke, before the next stroke appears.
    static let pauseBetweenStrokes: Duration = .milliseconds(550)
    /// Demonstration glide along a new stroke: time to travel it, then a rest before repeating.
    static let demoGlide: Double = 2.2
    static let demoRest: Double = 1.8
    /// Distance between guide dots, in samples (3 ≈ 7.5% of the letter's height).
    static let dotSpacing: Double = 3
}

/// Haptics for tracing. Kept gentle — these are for small hands.
@MainActor
enum TraceHaptics {
    private static let soft = UIImpactFeedbackGenerator(style: .soft)
    private static let medium = UIImpactFeedbackGenerator(style: .medium)
    private static let notify = UINotificationFeedbackGenerator()

    static func prepare() { soft.prepare(); medium.prepare(); notify.prepare() }
    static func grab() { soft.impactOccurred(intensity: 0.7) }
    static func dot() { soft.impactOccurred(intensity: 0.4) }
    static func strokeDone() { medium.impactOccurred(intensity: 0.85) }
    static func letterDone() { notify.notificationOccurred(.success) }
}

struct TraceCanvas: View {
    let letter: String
    let color: Color
    var onFirstTouch: () -> Void = {}
    /// Called when a stroke (other than the last) is finished — for its sound effect.
    var onStrokeDone: () -> Void = {}
    /// A tap on empty space around the letter (not on it) — used to pause.
    var onBackgroundTap: () -> Void = {}
    /// A right swipe that didn't pick up the handle — used to go back a letter.
    var onSwipeBack: () -> Void = {}
    var onComplete: () -> Void

    @State private var strokes: [LetterStroke] = []
    /// Index of the stroke being traced; equals `strokes.count` once the letter is done.
    @State private var activeStroke = 0
    /// Where the handle is along the active stroke, in (fractional) samples.
    @State private var progress: Double = 0
    /// How far the finger has traced along the active stroke; the handle eases toward it.
    @State private var target: Double = 0
    /// Number of guide dots the handle has passed on this stroke (for the haptic ticks).
    @State private var dotsPassed = 0
    /// True while the finger is dragging the handle (it can let go and pick it up again).
    @State private var isDragging = false
    @State private var lastFinger: CGPoint?
    @State private var isComplete = false
    @State private var isBetweenStrokes = false
    @State private var hasTouched = false
    /// Whether the current touch picked up the handle (then it's tracing, not a tap/swipe).
    @State private var grabbedThisTouch = false
    /// When the current stroke appeared, for timing its demonstration glide.
    @State private var strokeShownAt = Date()
    /// Ignore touches until the screen has finished sliding in, so the tap that
    /// opened it can never count as tracing.
    @State private var acceptsTouches = false
    @State private var loadToken = 0

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GeometryReader { proxy in
            let box = TraceCanvas.letterBox(in: proxy.size)
            let lineWidth = box.height * 0.17
            let handleSize = max(38, lineWidth * 0.82)

            ZStack {
                // 1. The quiet letter: one soft, flat tone.
                LetterPath(strokes: strokes, box: box)
                    .stroke(color.opacity(0.2), style: roundStyle(lineWidth))

                // 2. The color the child has created so far — one smooth ribbon per stroke.
                TracedPath(strokes: strokes, activeStroke: activeStroke, progress: progress, box: box)
                    .stroke(color, style: roundStyle(lineWidth))

                // 3. Guide, demonstration and handle for the current stroke only.
                if !isComplete, !isBetweenStrokes, activeStroke < strokes.count {
                    let stroke = strokes[activeStroke]

                    GuideDots(
                        points: stroke.points,
                        dots: TraceCanvas.dotIndices(for: stroke),
                        hiddenUpTo: progress + 2.2, // dots vanish under the handle
                        box: box,
                        dotSize: max(6, lineWidth * 0.14)
                    )
                    .transition(.opacity)

                    if showsDemo {
                        StrokeDemo(points: stroke.points, box: box, size: handleSize, startedAt: strokeShownAt)
                            .transition(.opacity)
                    }

                    TraceHandle(
                        direction: direction(of: stroke, at: progress, box: box),
                        size: handleSize,
                        isDragging: isDragging
                    )
                    .position(map(interpolate(stroke.points, at: progress), into: box))
                    .id(activeStroke) // a fresh pop-in for each new stroke
                    .transition(.scale(scale: 0.4).combined(with: .opacity))
                }
            }
            .animation(.easeInOut(duration: 0.3), value: showsDemo)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        handleTouch(at: value.location, box: box, lineWidth: lineWidth)
                    }
                    .onEnded { value in
                        defer {
                            lastFinger = nil
                            isDragging = false
                            grabbedThisTouch = false
                        }
                        guard !grabbedThisTouch else { return }
                        let dx = value.translation.width, dy = value.translation.height
                        if hypot(dx, dy) < 12 {
                            if !isOnLetter(value.location, box: box, lineWidth: lineWidth) { onBackgroundTap() }
                        } else if (dx > 90 || value.predictedEndTranslation.width > 180) && abs(dx) > abs(dy) * 1.5,
                                  // A drag that starts on or near the letter is a child tracing
                                  // (perhaps just missing the handle), never a "go back" swipe.
                                  !isOnLetter(value.startLocation, box: box, lineWidth: lineWidth, reach: lineWidth * 1.4) {
                            onSwipeBack()
                        }
                    }
            )
            .onAppear { load() }
            .onChange(of: letter) { load() }
            // Ease the handle toward the finger, frame by frame.
            .task(id: loadToken) { await runHandle() }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Letter \(letter)")
        .accessibilityHint("Drag the arrow along the letter with your finger")
        .accessibilityAddTraits(.allowsDirectInteraction)
    }

    /// Demonstrate the stroke until the child starts it.
    private var showsDemo: Bool {
        !reduceMotion && acceptsTouches && !isDragging && progress < 0.5 && target < 0.5
    }

    private func roundStyle(_ lineWidth: CGFloat) -> StrokeStyle {
        StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round)
    }

    // MARK: - Geometry

    static func letterBox(in size: CGSize) -> CGRect {
        // Leave room so the round stroke ends (half the line width) stay inside the frame.
        let h = min(size.height, size.width / LetterStrokes.aspect) * 0.84
        let w = h * LetterStrokes.aspect
        return CGRect(x: (size.width - w) / 2, y: (size.height - h) / 2, width: w, height: h)
    }

    /// Guide-dot positions (fractional sample indices), spread perfectly evenly from just
    /// after the start to the very end of the stroke, so they never bunch up.
    static func dotIndices(for stroke: LetterStroke) -> [Double] {
        let last = Double(stroke.points.count - 1)
        guard last > 0 else { return [] }
        let count = max(1, Int((last / TracePacing.dotSpacing).rounded()))
        return (1...count).map { last * Double($0) / Double(count) }
    }

    /// Direction of travel (in screen space) just ahead of the handle.
    private func direction(of stroke: LetterStroke, at progress: Double, box: CGRect) -> Angle {
        let pts = stroke.points
        guard pts.count > 1 else { return .zero }
        let from = min(progress, Double(pts.count - 1) - 0.5)
        let a = map(interpolate(pts, at: from), into: box)
        let b = map(interpolate(pts, at: min(from + 3, Double(pts.count - 1))), into: box)
        return .radians(atan2(b.y - a.y, b.x - a.x))
    }

    /// True when a point is on (or right next to) any stroke of the letter.
    private func isOnLetter(_ point: CGPoint, box: CGRect, lineWidth: CGFloat, reach: CGFloat? = nil) -> Bool {
        let reach = reach ?? lineWidth * 0.65
        return strokes.contains { stroke in
            stroke.points.contains { p in
                let q = map(p, into: box)
                return hypot(point.x - q.x, point.y - q.y) <= reach
            }
        }
    }

    // MARK: - Tracing

    private func load() {
        strokes = LetterStrokes.strokes(for: letter)
        activeStroke = 0
        progress = 0
        target = 0
        dotsPassed = 0
        isDragging = false
        isComplete = false
        isBetweenStrokes = false
        hasTouched = false
        lastFinger = nil
        acceptsTouches = false
        loadToken += 1
        TraceHaptics.prepare()
        Task {
            try? await Task.sleep(for: .milliseconds(700))
            strokeShownAt = Date()
            acceptsTouches = true
        }
    }

    private func handleTouch(at location: CGPoint, box: CGRect, lineWidth: CGFloat) {
        guard !isComplete, !isBetweenStrokes, acceptsTouches, activeStroke < strokes.count else { return }
        let stroke = strokes[activeStroke]
        let handle = map(interpolate(stroke.points, at: progress), into: box)
        let grabRadius = lineWidth * 1.15  // generous for small fingers
        let followRadius = lineWidth * 0.95 // how far off the line the finger may wander

        // Pick up the handle when the finger lands on or near it.
        if !isDragging {
            guard hypot(location.x - handle.x, location.y - handle.y) <= grabRadius else { return }
            isDragging = true
            grabbedThisTouch = true
            lastFinger = location
            TraceHaptics.grab()
            if !hasTouched {
                hasTouched = true
                onFirstTouch()
            }
        }

        // Sample between touch events so quick movements are still followed smoothly.
        var probes = [location]
        if let last = lastFinger {
            let d = hypot(location.x - last.x, location.y - last.y)
            let steps = Int(d / (followRadius * 0.3))
            if steps > 0 {
                probes = (1...steps).map { i in
                    let t = CGFloat(i) / CGFloat(steps + 1)
                    return CGPoint(x: last.x + (location.x - last.x) * t, y: last.y + (location.y - last.y) * t)
                } + [location]
            }
        }
        lastFinger = location

        // Project the finger onto the stroke (smoothly, between samples) and move the target
        // to the furthest point it's close to — within a leash ahead of the handle, so a
        // child who races off finds the handle waiting rather than skipping ahead.
        let points = stroke.points
        let lastIndex = points.count - 1
        let ceiling = min(Double(lastIndex), progress + TracePacing.leash)
        var newTarget = target
        for probe in probes {
            let firstSegment = min(Int(newTarget), lastIndex - 1)
            let lastSegment = min(Int(ceiling.rounded(.up)), lastIndex) - 1
            guard lastSegment >= firstSegment else { continue }
            for i in firstSegment...lastSegment {
                let a = map(points[i], into: box), b = map(points[i + 1], into: box)
                let abx = b.x - a.x, aby = b.y - a.y
                let lengthSquared = abx * abx + aby * aby
                var t = lengthSquared > 0 ? ((probe.x - a.x) * abx + (probe.y - a.y) * aby) / lengthSquared : 0
                t = min(max(t, 0), 1)
                let nearest = CGPoint(x: a.x + abx * t, y: a.y + aby * t)
                if hypot(probe.x - nearest.x, probe.y - nearest.y) <= followRadius {
                    newTarget = max(newTarget, min(Double(i) + Double(t), ceiling))
                }
            }
        }
        // Within a hair of the end counts as reaching it.
        if newTarget >= Double(lastIndex) - 0.6 { newTarget = Double(lastIndex) }
        if newTarget > target { target = newTarget }
    }

    /// Eases the handle toward `target` about 60 times a second — closely enough to feel
    /// attached to the finger, but never faster than `TracePacing.maxSpeed`.
    private func runHandle() async {
        let clock = ContinuousClock()
        var last = clock.now
        while !Task.isCancelled {
            try? await Task.sleep(for: .milliseconds(16))
            let now = clock.now
            let elapsed = now - last
            last = now
            let dt = min(0.05, Double(elapsed.components.seconds) + Double(elapsed.components.attoseconds) / 1e18)

            guard !isComplete, !isBetweenStrokes, activeStroke < strokes.count else { continue }
            let gap = target - progress
            if gap > 0.0001 {
                let eased = gap * (1 - exp(-dt * 20))             // follows the finger smoothly
                let step = min(gap, max(eased, 4 * dt), TracePacing.maxSpeed * dt)
                progress += step
            }

            // A light tick for each guide dot the handle passes.
            let passed = TraceCanvas.dotIndices(for: strokes[activeStroke]).filter { $0 <= progress + 0.5 }.count
            if passed > dotsPassed {
                dotsPassed = passed
                TraceHaptics.dot()
            }

            if progress >= Double(strokes[activeStroke].points.count - 1) - 0.01 {
                await finishStroke()
            }
        }
    }

    private func finishStroke() async {
        isDragging = false
        lastFinger = nil
        if activeStroke + 1 < strokes.count {
            TraceHaptics.strokeDone()
            onStrokeDone()
            // Hold the finished stroke for a moment, then reveal the next one.
            withAnimation(.easeOut(duration: 0.2)) { isBetweenStrokes = true }
            try? await Task.sleep(for: TracePacing.pauseBetweenStrokes)
            guard !Task.isCancelled else { return }
            activeStroke += 1
            progress = 0
            target = 0
            dotsPassed = 0
            strokeShownAt = Date()
            withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) { isBetweenStrokes = false }
        } else {
            withAnimation(.easeOut(duration: 0.15)) {
                activeStroke = strokes.count
                isComplete = true
            }
            TraceHaptics.letterDone()
            onComplete()
        }
    }
}

// MARK: - Drawing helpers

func map(_ unit: CGPoint, into box: CGRect) -> CGPoint {
    CGPoint(x: box.minX + unit.x * box.width, y: box.minY + unit.y * box.height)
}

/// A point part-way between samples, e.g. 3.4 = 40% of the way from sample 3 to 4.
func interpolate(_ points: [CGPoint], at index: Double) -> CGPoint {
    guard !points.isEmpty else { return .zero }
    let clamped = min(max(index, 0), Double(points.count - 1))
    let i = Int(clamped)
    guard i < points.count - 1 else { return points[points.count - 1] }
    let f = CGFloat(clamped - Double(i))
    let a = points[i], b = points[i + 1]
    return CGPoint(x: a.x + (b.x - a.x) * f, y: a.y + (b.y - a.y) * f)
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

/// Finished strokes in full, plus the active stroke up to the handle.
struct TracedPath: Shape {
    let strokes: [LetterStroke]
    let activeStroke: Int
    let progress: Double
    let box: CGRect

    func path(in rect: CGRect) -> Path {
        var path = Path()
        for (s, stroke) in strokes.enumerated() where s <= activeStroke && !stroke.points.isEmpty {
            if s < activeStroke {
                path.move(to: map(stroke.points[0], into: box))
                for p in stroke.points.dropFirst() { path.addLine(to: map(p, into: box)) }
            } else {
                // Nothing to color until the child moves the handle.
                guard progress > 0.05 else { continue }
                path.move(to: map(stroke.points[0], into: box))
                let whole = min(Int(progress), stroke.points.count - 1)
                if whole >= 1 {
                    for i in 1...whole { path.addLine(to: map(stroke.points[i], into: box)) }
                }
                path.addLine(to: map(interpolate(stroke.points, at: progress), into: box))
            }
        }
        return path
    }
}

/// Evenly spaced white dots along the part of the current stroke still to be traced.
/// Each dot keeps its place; dots simply disappear as the handle reaches them.
private struct GuideDots: View {
    let points: [CGPoint]
    let dots: [Double]
    let hiddenUpTo: Double
    let box: CGRect
    let dotSize: CGFloat

    var body: some View {
        Canvas { context, _ in
            for index in dots where index > hiddenUpTo {
                let c = map(interpolate(points, at: index), into: box)
                context.fill(
                    Path(ellipseIn: CGRect(x: c.x - dotSize / 2, y: c.y - dotSize / 2, width: dotSize, height: dotSize)),
                    with: .color(.white.opacity(0.95))
                )
            }
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// A soft "ghost" handle that glides slowly along a stroke to show how to trace it,
/// then rests and repeats.
private struct StrokeDemo: View {
    let points: [CGPoint]
    let box: CGRect
    let size: CGFloat
    let startedAt: Date

    var body: some View {
        TimelineView(.animation) { timeline in
            let period = TracePacing.demoGlide + TracePacing.demoRest
            let t = max(0, timeline.date.timeIntervalSince(startedAt)).truncatingRemainder(dividingBy: period)
            let f = min(1, t / TracePacing.demoGlide)
            // Ease in and out so it starts and lands gently.
            let eased = f * f * (3 - 2 * f)
            let gliding = t < TracePacing.demoGlide
            // Fade in at the start, fade out at the end of each glide.
            let opacity = gliding ? min(1, f / 0.12) * min(1, (1 - f) / 0.18) : 0
            let p = map(interpolate(points, at: eased * Double(points.count - 1)), into: box)

            // A soft wobble, like a real bubble floating along.
            let wobble = sin(timeline.date.timeIntervalSinceReferenceDate * 7) * 0.04

            SoapBubble(size: size * 0.86)
                .scaleEffect(x: 1 + wobble, y: 1 - wobble)
                .position(p)
                .opacity(opacity)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

/// A see-through soap bubble: clear in the middle, with a rainbow sheen around the rim,
/// a bright window highlight and a little sparkle, so it reads as round rather than flat.
struct SoapBubble: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            // Body: almost clear in the middle, thicker and milkier toward the edge.
            Circle()
                .fill(RadialGradient(
                    colors: [.white.opacity(0.06), .white.opacity(0.12), .white.opacity(0.42)],
                    center: .center, startRadius: 0, endRadius: size * 0.5))

            // Rainbow film on the rim.
            Circle()
                .strokeBorder(AngularGradient(
                    colors: [Color(hex: "#FF9ECF"), Color(hex: "#FFE38A"), Color(hex: "#9EF0C0"),
                             Color(hex: "#8FD3FF"), Color(hex: "#C9A8FF"), Color(hex: "#FF9ECF")],
                    center: .center, angle: .degrees(-40)),
                              lineWidth: size * 0.075)
                .opacity(0.75)
                .blur(radius: size * 0.012)

            // Crisp outer edge so it stands out on pale backgrounds.
            Circle()
                .strokeBorder(.white.opacity(0.9), lineWidth: max(1.5, size * 0.025))

            // Shadowed lower edge gives it volume.
            Circle()
                .strokeBorder(LinearGradient(colors: [.clear, Color(hex: "#4B2A86").opacity(0.22)],
                                             startPoint: .top, endPoint: .bottom),
                              lineWidth: size * 0.06)

            // Big curved window highlight (top-left)…
            Ellipse()
                .fill(LinearGradient(colors: [.white.opacity(0.95), .white.opacity(0.15)],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
                .frame(width: size * 0.34, height: size * 0.2)
                .rotationEffect(.degrees(-38))
                .offset(x: -size * 0.17, y: -size * 0.2)

            // …and a small sparkle on the opposite side.
            Circle()
                .fill(.white.opacity(0.85))
                .frame(width: size * 0.09, height: size * 0.09)
                .offset(x: size * 0.22, y: size * 0.2)
        }
        .frame(width: size, height: size)
        .shadow(color: Color(hex: "#4B2A86").opacity(0.18), radius: size * 0.08, y: size * 0.05)
    }
}

/// White "follow me" handle with a green arrow pointing along the stroke.
private struct TraceHandle: View {
    let direction: Angle
    let size: CGFloat
    let isDragging: Bool

    @State private var breathe = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            Circle()
                .fill(.white)
                .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
            Image(systemName: "chevron.right")
                .font(.system(size: size * 0.42, weight: .heavy))
                .foregroundStyle(Color(hex: "#3DBE5A"))
                .rotationEffect(direction)
                .animation(.easeOut(duration: 0.2), value: direction)
        }
        .frame(width: size, height: size)
        // Gently "breathes" while waiting to be picked up; stays still while dragged.
        .scaleEffect(isDragging ? 1.12 : (breathe ? 1.1 : 1))
        .animation(.spring(response: 0.25, dampingFraction: 0.7), value: isDragging)
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .onAppear {
            guard !reduceMotion else { return }
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) { breathe = true }
        }
    }
}

#Preview(traits: .landscapeLeft) {
    TraceCanvas(letter: "G", color: AlphabetTheme.coral.letterColor) {}
        .padding(40)
        .background(AlphabetTheme.coral.backgroundColor)
}
