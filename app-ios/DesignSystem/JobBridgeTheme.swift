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
        ZStack {
            Rectangle()
                .fill(palette.backgroundBase)

            MeshGradient(
                width: 3,
                height: 3,
                points: [
                    SIMD2<Float>(0.0, 0.0), SIMD2<Float>(0.48, 0.02), SIMD2<Float>(1.0, 0.0),
                    SIMD2<Float>(0.03, 0.52), SIMD2<Float>(0.54, 0.44), SIMD2<Float>(0.98, 0.50),
                    SIMD2<Float>(0.0, 1.0), SIMD2<Float>(0.48, 0.98), SIMD2<Float>(1.0, 1.0)
                ],
                colors: palette.meshColors,
                background: palette.backgroundBase
            )

            Circle()
                .fill(palette.accent.opacity(palette.isDarkMode ? 0.18 : 0.12))
                .frame(width: 360, height: 360)
                .blur(radius: 84)
                .offset(x: -120, y: -210)

            Circle()
                .fill(palette.highlight.opacity(palette.isDarkMode ? 0.10 : 0.05))
                .frame(width: 420, height: 420)
                .blur(radius: 120)
                .offset(x: 92, y: 250)

            LinearGradient(
                colors: [
                    Color.black.opacity(palette.isDarkMode ? 0.24 : 0.03),
                    Color.clear,
                    Color.black.opacity(palette.isDarkMode ? 0.32 : 0.06)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct JobBridgePalette {
    let colorScheme: ColorScheme

    var isDarkMode: Bool { colorScheme == .dark }

    var accent: Color {
        Color(red: 0.22, green: 0.49, blue: 0.98)
    }

    var highlight: Color {
        isDarkMode
            ? Color(red: 0.54, green: 0.71, blue: 1.0)
            : Color(red: 0.56, green: 0.74, blue: 1.0)
    }

    var selectionAccent: Color {
        isDarkMode
            ? Color(red: 0.20, green: 0.82, blue: 0.96)
            : Color(red: 0.16, green: 0.72, blue: 0.92)
    }

    var backgroundBase: Color {
        isDarkMode
            ? Color(red: 0.03, green: 0.04, blue: 0.08)
            : Color(red: 0.93, green: 0.95, blue: 0.98)
    }

    var meshColors: [Color] {
        if isDarkMode {
            return [
                Color(red: 0.04, green: 0.05, blue: 0.09),
                Color(red: 0.08, green: 0.10, blue: 0.16),
                Color(red: 0.03, green: 0.04, blue: 0.07),
                Color(red: 0.07, green: 0.10, blue: 0.20),
                Color(red: 0.11, green: 0.15, blue: 0.26),
                Color(red: 0.05, green: 0.07, blue: 0.13),
                Color(red: 0.04, green: 0.05, blue: 0.09),
                Color(red: 0.07, green: 0.09, blue: 0.16),
                Color(red: 0.03, green: 0.04, blue: 0.08)
            ]
        }

        return [
            Color(red: 0.96, green: 0.97, blue: 1.00),
            Color(red: 0.90, green: 0.94, blue: 1.00),
            Color(red: 0.98, green: 0.99, blue: 1.00),
            Color(red: 0.92, green: 0.95, blue: 1.00),
            Color(red: 0.86, green: 0.92, blue: 1.00),
            Color(red: 0.95, green: 0.97, blue: 1.00),
            Color(red: 0.97, green: 0.98, blue: 1.00),
            Color(red: 0.91, green: 0.95, blue: 1.00),
            Color(red: 0.98, green: 0.99, blue: 1.00)
        ]
    }

    var shellFill: LinearGradient {
        LinearGradient(
            colors: isDarkMode
                ? [
                    Color(red: 0.17, green: 0.19, blue: 0.25),
                    Color(red: 0.13, green: 0.15, blue: 0.21)
                ]
                : [
                    Color(red: 0.99, green: 0.995, blue: 1.0).opacity(0.96),
                    Color(red: 0.94, green: 0.96, blue: 0.99).opacity(0.94)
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
            : Color(red: 0.77, green: 0.82, blue: 0.90).opacity(0.72)
    }

    var shellHighlight: Color {
        isDarkMode ? Color.white.opacity(0.08) : Color.white.opacity(0.34)
    }

    var shellLowlight: Color {
        isDarkMode ? Color.black.opacity(0.18) : Color(red: 0.73, green: 0.79, blue: 0.88).opacity(0.24)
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
        isDarkMode ? Color.white.opacity(0.10) : Color.white.opacity(0.28)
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
