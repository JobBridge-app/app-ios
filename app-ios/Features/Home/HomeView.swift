//
//  HomeView.swift
//  app-ios
//
//  Created by Codex on 26.06.26.
//

import SwiftUI

struct HomeView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.displayScale) private var displayScale

    let displayName: String
    let isSigningOut: Bool
    let onSignOut: () -> Void

    private var palette: JobBridgePalette {
        JobBridgePalette(colorScheme: colorScheme)
    }

    var body: some View {
        GeometryReader { proxy in
            let layout = HomeLayout(proxy: proxy, displayScale: displayScale)

            ZStack {
                JobBridgeBackdrop(palette: palette)
                    .frame(width: layout.viewportWidth, height: layout.viewportHeight)

                VStack(spacing: 24) {
                    JobBridgeLogoBadge(palette: palette, size: 92)

                    VStack(alignment: .center, spacing: 12) {
                        Text("Hallo, \(displayName)")
                            .font(.system(size: 36, weight: .bold, design: .default))
                            .foregroundStyle(palette.primaryText)
                            .multilineTextAlignment(.center)
                            .minimumScaleFactor(0.78)
                            .lineLimit(2)

                        Text("Du bist mit JobBridge verbunden.")
                            .font(.title3.weight(.medium))
                            .foregroundStyle(palette.secondaryText)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)

                    JobBridgeActionButton(
                        palette: palette,
                        title: isSigningOut ? "Ausloggen..." : "Ausloggen",
                        role: .secondary,
                        isEnabled: !isSigningOut,
                        action: onSignOut
                    )
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 34)
                .frame(width: layout.cardWidth)
                .glassEffect(
                    Glass.regular.tint(palette.accent.opacity(palette.isDarkMode ? 0.08 : 0.06)),
                    in: RoundedRectangle(cornerRadius: JobBridgeTokens.shellCornerRadius, style: .continuous)
                )
                .overlay {
                    RoundedRectangle(cornerRadius: JobBridgeTokens.shellCornerRadius, style: .continuous)
                        .strokeBorder(palette.shellStroke, lineWidth: 1)
                }
                .shadow(color: palette.shellShadow, radius: 28, x: 0, y: 22)
            }
            .frame(width: layout.viewportWidth, height: layout.viewportHeight, alignment: .center)
            .background(palette.backgroundBase)
            .clipped()
        }
        .ignoresSafeArea()
    }
}

private struct HomeLayout {
    let viewportWidth: CGFloat
    let viewportHeight: CGFloat
    let cardWidth: CGFloat

    init(proxy: GeometryProxy, displayScale: CGFloat) {
        viewportWidth = Self.aligned(proxy.size.width, displayScale: displayScale)
        viewportHeight = Self.aligned(proxy.size.height, displayScale: displayScale)

        let horizontalInset = min(max(viewportWidth * 0.052, 18), 24)
        cardWidth = Self.aligned(
            min(JobBridgeTokens.shellMaxWidth, max(viewportWidth - (horizontalInset * 2), 0)),
            displayScale: displayScale
        )
    }

    private static func aligned(_ value: CGFloat, displayScale: CGFloat) -> CGFloat {
        guard displayScale > 0 else { return value }
        return (value * displayScale).rounded(.down) / displayScale
    }
}

#if !NO_PREVIEWS
#Preview("Home Dark") {
    HomeView(
        displayName: "Rezan",
        isSigningOut: false,
        onSignOut: { }
    )
    .preferredColorScheme(.dark)
}
#endif
