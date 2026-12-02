//
//  ProgressStore.swift
//  Toto ABC
//
//  Remembers where the child got to, so closing the app never loses their place.
//
//  Progress is saved in two places:
//  • on the device (UserDefaults), so it works offline and without iCloud;
//  • in the family's own iCloud (NSUbiquitousKeyValueStore), so it comes back after
//    deleting and reinstalling the app, and follows them to other iPhones and iPads
//    signed in to the same Apple Account.
//  Only Apple and the family can see the iCloud copy — nothing is sent to us, so the
//  app still collects no data.
//

import Foundation
import Observation

@Observable
final class ProgressStore {
    /// The letter to pick up from next time (0 = A).
    private(set) var currentIndex = 0
    /// Letters the child has fully traced at least once.
    private(set) var finishedLetters: Set<String> = []

    /// When the progress last changed, so the newest copy wins when devices disagree.
    @ObservationIgnored private var updatedAt = Date.distantPast
    @ObservationIgnored private let local = UserDefaults.standard
    @ObservationIgnored private let cloud = NSUbiquitousKeyValueStore.default
    @ObservationIgnored private var cloudObserver: NSObjectProtocol?

    private enum Key {
        static let index = "progress.currentIndex"
        static let finished = "progress.finishedLetters"
        static let updated = "progress.updatedAt"
    }

    init() {
        apply(Self.read(from: local))
        merge(Self.read(from: cloud))

        // Hear about progress made on another device (or restored after a reinstall).
        cloudObserver = NotificationCenter.default.addObserver(
            forName: NSUbiquitousKeyValueStore.didChangeExternallyNotification,
            object: cloud, queue: .main
        ) { [weak self] _ in
            MainActor.assumeIsolated {
                guard let self else { return }
                self.merge(Self.read(from: self.cloud))
            }
        }
        cloud.synchronize()
    }

    // MARK: - Recording progress

    /// The child is now on this letter.
    func reached(_ index: Int) {
        guard index != currentIndex, LetterJourney.all.indices.contains(index) else { return }
        currentIndex = index
        save()
    }

    /// The child finished tracing this letter.
    func finished(_ letter: String) {
        guard !finishedLetters.contains(letter) else { return }
        finishedLetters.insert(letter)
        save()
    }

    /// The whole alphabet is done: next time starts again at A (finished letters are kept).
    func finishedAlphabet() {
        currentIndex = 0
        save()
    }

    /// A grown-up chose to start again: the next journey begins at A.
    /// Finished letters are kept, so the record of what the child has done stays.
    func startOver() {
        guard currentIndex != 0 else { return }
        currentIndex = 0
        save()
    }

    // MARK: - Saving and syncing

    private struct Snapshot {
        var index: Int
        var finished: Set<String>
        var updated: Date
    }

    private static func read(from store: UserDefaults) -> Snapshot {
        Snapshot(index: store.integer(forKey: Key.index),
                 finished: Set(store.stringArray(forKey: Key.finished) ?? []),
                 updated: Date(timeIntervalSince1970: store.double(forKey: Key.updated)))
    }

    private static func read(from store: NSUbiquitousKeyValueStore) -> Snapshot {
        Snapshot(index: Int(store.longLong(forKey: Key.index)),
                 finished: Set(store.array(forKey: Key.finished) as? [String] ?? []),
                 updated: Date(timeIntervalSince1970: store.double(forKey: Key.updated)))
    }

    private func apply(_ snapshot: Snapshot) {
        currentIndex = LetterJourney.all.indices.contains(snapshot.index) ? snapshot.index : 0
        finishedLetters = snapshot.finished
        updatedAt = snapshot.updated
    }

    /// Combines another copy with ours: finished letters add up, and the most recent
    /// "current letter" wins. Saves back if anything changed.
    private func merge(_ other: Snapshot) {
        let combined = finishedLetters.union(other.finished)
        let newer = other.updated > updatedAt
        guard combined != finishedLetters || newer else { return }
        finishedLetters = combined
        if newer, LetterJourney.all.indices.contains(other.index) {
            currentIndex = other.index
            updatedAt = other.updated
        }
        save(touch: false)
    }

    private func save(touch: Bool = true) {
        if touch { updatedAt = Date() }
        let finished = finishedLetters.sorted()
        let updated = updatedAt.timeIntervalSince1970

        local.set(currentIndex, forKey: Key.index)
        local.set(finished, forKey: Key.finished)
        local.set(updated, forKey: Key.updated)

        cloud.set(Int64(currentIndex), forKey: Key.index)
        cloud.set(finished, forKey: Key.finished)
        cloud.set(updated, forKey: Key.updated)
    }
}
