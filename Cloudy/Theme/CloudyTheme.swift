//
//  CloudyTheme.swift
//  Cloudy
//
//  Visual: Cloud Dancer White — soft gradient, glass, fluffy clouds.
//

import SwiftUI

enum CloudyTheme {
    static let bgTop = Color(hex: "CBD4F0")
    static let bgMid = Color(hex: "E0D8E5")
    static let bgBottom = Color(hex: "F2D5CC")
    static let textMain = Color(hex: "5A6B85")
    static let textLight = Color(hex: "8E9BB0")
    static let cloudWhite = Color.white
    static let glass = Color.white.opacity(0.25)
    static let glassBorder = Color.white.opacity(0.4)
    static let shadowSoft = Color.black.opacity(0.06)

    static var backgroundGradient: LinearGradient {
        LinearGradient(
            colors: [bgTop, bgMid, bgBottom],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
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
