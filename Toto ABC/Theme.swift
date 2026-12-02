//
//  Theme.swift
//  Toto ABC
//
//  Shared colors and the six pastel background families from DESIGN_GUIDE.md.
//

import SwiftUI
import UIKit

enum AlphabetTheme: CaseIterable {
    case coral, peach, yellow, mint, sky, lavender

    /// Families repeat in order A, B, C … so the journey stays varied but coherent.
    static func forIndex(_ index: Int) -> AlphabetTheme {
        allCases[index % allCases.count]
    }

    var backgroundAsset: String {
        switch self {
        case .coral: "bgPastelCoral"
        case .peach: "bgPastelPeach"
        case .yellow: "bgPastelYellow"
        case .mint: "bgPastelMint"
        case .sky: "bgPastelSky"
        case .lavender: "bgPastelLavender"
        }
    }

    var backgroundColor: Color {
        switch self {
        case .coral: Color(hex: "#FFADAD")
        case .peach: Color(hex: "#FFD6A5")
        case .yellow: Color(hex: "#FDFFB6")
        case .mint: Color(hex: "#CAFFBF")
        case .sky: Color(hex: "#9BF6FF")
        case .lavender: Color(hex: "#BDB2FF")
        }
    }

    /// The rich color the letter becomes only once the child traces it.
    var letterColor: Color {
        switch self {
        case .coral: Color(hex: "#B4233B")
        case .peach: Color(hex: "#C95A18")
        case .yellow: Color(hex: "#8A6D00")
        case .mint: Color(hex: "#166534")
        case .sky: Color(hex: "#0369A1")
        case .lavender: Color(hex: "#4B0082")
        }
    }
}

extension AlphabetTheme {
    /// Color for the first letter of the country name. It normally matches the traced
    /// letter, but the purple family's indigo is the same as the rest of the word, so
    /// purple scenes use a bright pink to make the first letter stand out.
    var titleHighlight: Color {
        self == .lavender ? Color(hex: "#E8358A") : letterColor
    }
}

enum Brand {
    static let indigo = Color(hex: "#4B0082")
    static let purple = Color(hex: "#5B2FD6")
    static let lavender = Color(hex: "#EDE7FF")
}

/// True when an image with this name exists in the asset catalog.
/// Lets every letter work today, and pick up new artwork automatically when it is added.
func assetExists(_ name: String?) -> Bool {
    guard let name else { return false }
    return UIImage(named: name) != nil
}

extension Color {
    init(hex: String) {
        let value = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var integer: UInt64 = 0
        Scanner(string: value).scanHexInt64(&integer)

        let r, g, b, a: UInt64
        switch value.count {
        case 3:
            (r, g, b, a) = ((integer >> 8) * 17, (integer >> 4 & 0xF) * 17, (integer & 0xF) * 17, 255)
        case 6:
            (r, g, b, a) = (integer >> 16, integer >> 8 & 0xFF, integer & 0xFF, 255)
        case 8:
            (r, g, b, a) = (integer >> 24, integer >> 16 & 0xFF, integer >> 8 & 0xFF, integer & 0xFF)
        default:
            (r, g, b, a) = (0, 0, 0, 255)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
