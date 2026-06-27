//
//  JobBridgeTheme.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import SwiftUI

struct JobBridgeBackdrop: View {
    let palette: JobBridgePalette

    var body: some View {
        Rectangle()
            .fill(palette.backgroundBase)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct JobBridgePalette {
    let colorScheme: ColorScheme

    var isDarkMode: Bool { colorScheme == .dark }

    var brandBlue: Color {
        Color(red: 0.063, green: 0.404, blue: 0.996)
    }

    var accent: Color {
        brandBlue
    }

    var highlight: Color {
        brandBlue
    }

    var selectionAccent: Color {
        brandBlue
    }

    var backgroundBase: Color {
        isDarkMode ? .black : .white
    }

    var shellFill: LinearGradient {
        LinearGradient(
            colors: isDarkMode
                ? [
                    Color(red: 0.15, green: 0.17, blue: 0.23).opacity(0.94),
                    Color(red: 0.10, green: 0.12, blue: 0.18).opacity(0.92)
                ]
                : [
                    Color.white.opacity(0.88),
                    Color(red: 0.95, green: 0.97, blue: 1.0).opacity(0.82)
                ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var panelFill: LinearGradient {
        LinearGradient(
            colors: isDarkMode
                ? [
                    Color.white.opacity(0.07),
                    Color.white.opacity(0.04)
                ]
                : [
                    Color.white.opacity(0.86),
                    Color.white.opacity(0.70)
                ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var shellStroke: Color {
        isDarkMode
            ? Color.white.opacity(0.10)
            : Color.white.opacity(0.74)
    }

    var shellHighlight: Color {
        isDarkMode ? Color.white.opacity(0.08) : Color.white.opacity(0.34)
    }

    var shellLowlight: Color {
        isDarkMode ? Color.black.opacity(0.18) : Color(red: 0.58, green: 0.66, blue: 0.78).opacity(0.16)
    }

    var shellShadow: Color {
        Color.black.opacity(isDarkMode ? 0.34 : 0.16)
    }

    var primaryText: Color {
        isDarkMode ? Color.white.opacity(0.98) : Color.black.opacity(0.88)
    }

    var secondaryText: Color {
        isDarkMode ? Color.white.opacity(0.68) : Color.black.opacity(0.58)
    }

    var placeholderText: Color {
        isDarkMode ? Color.white.opacity(0.34) : Color.black.opacity(0.30)
    }

    var disabledText: Color {
        isDarkMode ? Color.white.opacity(0.54) : Color.white.opacity(0.72)
    }

    var disabledAccent: Color {
        accent.opacity(isDarkMode ? 0.34 : 0.40)
    }

    var controlStroke: Color {
        isDarkMode ? Color.white.opacity(0.14) : Color.black.opacity(0.08)
    }

    var primaryButtonStroke: Color {
        isDarkMode ? Color.white.opacity(0.14) : Color.white.opacity(0.34)
    }

    var primaryButtonTint: Color {
        brandBlue
    }

    var primaryButtonShadow: Color {
        primaryButtonTint.opacity(isDarkMode ? 0.28 : 0.22)
    }

    var selectedControlFill: LinearGradient {
        LinearGradient(
            colors: isDarkMode
                ? [
                    Color.white.opacity(0.10),
                    Color.white.opacity(0.06)
                ]
                : [
                    Color.white.opacity(0.84),
                    Color(red: 0.94, green: 0.96, blue: 1.0).opacity(0.72)
                ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var unselectedControlFill: LinearGradient {
        LinearGradient(
            colors: isDarkMode
                ? [
                    Color.white.opacity(0.07),
                    Color.white.opacity(0.045)
                ]
                : [
                    Color.white.opacity(0.76),
                    Color.white.opacity(0.58)
                ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    var logoCore: Color {
        isDarkMode ? Color(red: 0.02, green: 0.05, blue: 0.12) : Color(red: 0.96, green: 0.98, blue: 1.0)
    }

    var logoRingTop: Color {
        isDarkMode ? Color.white.opacity(0.56) : Color.white.opacity(0.96)
    }

    var logoRingBottom: Color {
        isDarkMode ? Color.white.opacity(0.22) : Color(red: 0.78, green: 0.83, blue: 0.91)
    }
}

enum JobBridgeTokens {
    static let shellMaxWidth: CGFloat = 720
    static let shellCornerRadius: CGFloat = 34
    static let controlCornerRadius: CGFloat = 28
    static let headerContentMaxWidth: CGFloat = 560
    static let narrativeContentMaxWidth: CGFloat = 560
    static let screenHorizontalPaddingMin: CGFloat = 18
    static let screenHorizontalPaddingMax: CGFloat = 24
    static let screenVerticalPaddingMin: CGFloat = 18
    static let screenVerticalPaddingMax: CGFloat = 28
    static let shellHorizontalPadding: CGFloat = 28
    static let shellVerticalPadding: CGFloat = 30
    static let shellSpacing: CGFloat = 34
}
