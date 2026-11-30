//
//  LetterJourney.swift
//  Toto ABC
//
//  One model drives the whole experience for each letter (DESIGN_GUIDE.md §11).
//

import SwiftUI

struct LetterJourney: Identifiable {
    let letter: String
    /// Name shown and spoken in the reveal. For X this is the explorer moment.
    let country: String
    let theme: AlphabetTheme
    /// Flag palette, used for the celebration confetti and the fallback scene.
    let flagColors: [Color]

    var id: String { letter }
    var backgroundAsset: String { theme.backgroundAsset }
    var letterColor: Color { theme.letterColor }
    var celebrationAsset: String { "letterCelebrate\(letter)" }
    var sceneAsset: String {
        "scene\(letter)\(country.replacingOccurrences(of: " ", with: ""))"
    }
    var isExplorerSpecial: Bool { letter == "X" }

    /// What the app says when the country appears.
    var revealPhrase: String {
        isExplorerSpecial ? "X marks the spot!" : "\(letter) is for \(country)!"
    }
}

extension LetterJourney {
    static let all: [LetterJourney] = {
        let rows: [(String, String, [String])] = [
            ("A", "Algeria", ["#006233", "#FFFFFF", "#D21034"]),
            ("B", "Brazil", ["#009C3B", "#FFDF00", "#002776", "#FFFFFF"]),
            ("C", "Canada", ["#D80621", "#FFFFFF"]),
            ("D", "Denmark", ["#C8102E", "#FFFFFF"]),
            ("E", "Egypt", ["#CE1126", "#FFFFFF", "#000000", "#C09300"]),
            ("F", "France", ["#0055A4", "#FFFFFF", "#EF4135"]),
            ("G", "Ghana", ["#CE1126", "#FCD116", "#006B3F", "#000000"]),
            ("H", "Hungary", ["#CE2939", "#FFFFFF", "#477050"]),
            ("I", "Indonesia", ["#FF0000", "#FFFFFF"]),
            ("J", "Japan", ["#FFFFFF", "#BC002D"]),
            ("K", "Kenya", ["#000000", "#BB0000", "#006600", "#FFFFFF"]),
            ("L", "Laos", ["#CE1126", "#002868", "#FFFFFF"]),
            ("M", "Mexico", ["#006847", "#FFFFFF", "#CE1126"]),
            ("N", "Norway", ["#BA0C2F", "#FFFFFF", "#00205B"]),
            ("O", "Oman", ["#DB161B", "#FFFFFF", "#008000"]),
            ("P", "Peru", ["#D91023", "#FFFFFF"]),
            ("Q", "Qatar", ["#8A1538", "#FFFFFF"]),
            ("R", "Rwanda", ["#00A1DE", "#FAD201", "#20603D"]),
            ("S", "South Africa", ["#007A4D", "#FFB612", "#DE3831", "#002395", "#000000", "#FFFFFF"]),
            ("T", "Thailand", ["#A51931", "#FFFFFF", "#2D2A4A"]),
            ("U", "Uganda", ["#000000", "#FCDC04", "#D90000"]),
            ("V", "Vietnam", ["#DA251D", "#FFFF00"]),
            ("W", "Wales", ["#FFFFFF", "#00B140", "#D30731"]),
            ("X", "Explorer", ["#F5B700", "#8B5A2B", "#2E86DE"]),
            ("Y", "Yemen", ["#CE1126", "#FFFFFF", "#000000"]),
            ("Z", "Zambia", ["#198A00", "#DE2010", "#000000", "#EF7D00"]),
        ]

        return rows.enumerated().map { index, row in
            LetterJourney(
                letter: row.0,
                country: row.1,
                theme: .forIndex(index),
                flagColors: row.2.map { Color(hex: $0) }
            )
        }
    }()
}
