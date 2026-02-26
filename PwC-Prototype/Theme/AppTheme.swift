
//
//  AppTheme.swift
//  PwC-Prototype
//
//  Created by Ahmad Fares Mzayek on 07/02/2026.
//

import SwiftUI

struct AppTheme {
    static let primaryGold = Color(hex: 0xD4AF37) // Standard gold
    static let secondaryAmber = Color(hex: 0xFFBF00) // Brighter amber
    static let darkBackground = Color(hex: 0x121212) // Near black
    static let surfaceColor = Color(hex: 0x1E1E1E) // Dark grey
    static let successGreen = Color(hex: 0x4CAF50)
    static let warningYellow = Color(hex: 0xFFC107)
    static let errorRed = Color(hex: 0xF44336)
    static let aiPurple = Color(hex: 0x9B51E0) // For AI features
    
    static let goldGradient = LinearGradient(colors: [Color(hex: 0xF2C94C), Color(hex: 0xF2994A)], startPoint: .topLeading, endPoint: .bottomTrailing)
    static let darkGradient = LinearGradient(colors: [Color(hex: 0x333333), Color(hex: 0x000000)], startPoint: .top, endPoint: .bottom)
    
    struct Fonts {
        static let hugeTitle = Font.system(size: 34, weight: .bold, design: .rounded)
        static let title1 = Font.system(size: 28, weight: .bold, design: .default)
        static let headline = Font.system(size: 20, weight: .semibold, design: .default)
        static let body = Font.system(size: 16, weight: .regular, design: .default)
        static let caption = Font.system(size: 12, weight: .regular, design: .default)
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }
}
