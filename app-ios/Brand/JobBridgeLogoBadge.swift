//
//  JobBridgeLogoBadge.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import SwiftUI

struct JobBridgeLogoBadge: View {
    let palette: JobBridgePalette
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(palette.logoCore)

            Circle()
                .strokeBorder(
                    LinearGradient(
                        colors: [palette.logoRingTop, palette.logoRingBottom],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: size * 0.11
                )

            Image("JobBridgeLogo")
                .resizable()
                .interpolation(.high)
                .scaledToFit()
                .frame(width: size * 0.74, height: size * 0.74)
                .scaleEffect(1.14)
                .shadow(color: palette.accent.opacity(0.10), radius: 8, x: 0, y: 4)
        }
        .frame(width: size, height: size)
        .shadow(color: Color.black.opacity(palette.isDarkMode ? 0.20 : 0.10), radius: 18, x: 0, y: 14)
        .accessibilityHidden(true)
    }
}
