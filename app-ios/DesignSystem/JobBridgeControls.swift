//
//  JobBridgeControls.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import SwiftUI

struct JobBridgePressableStyle: ButtonStyle {
    let pressedScale: CGFloat

    init(pressedScale: CGFloat = 0.96) {
        self.pressedScale = pressedScale
    }

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? pressedScale : 1)
            .brightness(configuration.isPressed ? -0.015 : 0)
            .animation(.snappy(duration: 0.18, extraBounce: 0), value: configuration.isPressed)
    }
}

struct EntrySelectionCard: View {
    let palette: JobBridgePalette
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    let isSelected: Bool
    let action: () -> Void

    private var shape: RoundedRectangle {
        RoundedRectangle(cornerRadius: JobBridgeTokens.controlCornerRadius, style: .continuous)
    }

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .center, spacing: 16) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(title)
                            .font(.title3.weight(.semibold))
                            .foregroundStyle(palette.primaryText)

                        Text(subtitle)
                            .font(.title3.weight(.medium))
                            .foregroundStyle(palette.secondaryText)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    selectionIndicator
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
            .frame(maxWidth: .infinity, minHeight: 132, alignment: .leading)
            .background(selectionBackground)
            .overlay {
                shape
                    .strokeBorder(isSelected ? palette.selectionAccent.opacity(0.72) : palette.controlStroke, lineWidth: isSelected ? 1.5 : 1)
            }
            .scaleEffect(isSelected ? 1.012 : 1)
            .contentShape(shape)
            .shadow(color: isSelected ? palette.selectionAccent.opacity(0.18) : Color.black.opacity(0.08), radius: isSelected ? 24 : 12, x: 0, y: isSelected ? 12 : 8)
        }
        .buttonStyle(JobBridgePressableStyle())
        .accessibilityAddTraits(isSelected ? [.isSelected] : [])
        .glassEffectTransition(.materialize)
    }

    private var selectionBackground: some View {
        shape
            .fill(selectionFill)
            .overlay {
                shape
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(palette.isDarkMode ? 0.05 : 0.26),
                                .clear,
                                Color.black.opacity(palette.isDarkMode ? 0.05 : 0.02)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
    }

    private var selectionIndicator: some View {
        ZStack {
            Circle()
                .fill(isSelected ? palette.selectionAccent : Color.clear)

            Circle()
                .strokeBorder(isSelected ? palette.selectionAccent.opacity(0.72) : palette.controlStroke, lineWidth: 1)

            if isSelected {
                Image(systemName: "checkmark")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(.white)
            }
        }
        .frame(width: 42, height: 42)
    }

    private var selectionFill: LinearGradient {
        isSelected ? palette.selectedControlFill : palette.unselectedControlFill
    }
}

struct JobBridgeInputSection<Content: View>: View {
    let palette: JobBridgePalette
    let title: LocalizedStringKey
    let caption: LocalizedStringKey
    let isFocused: Bool
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title3.weight(.semibold))
                .foregroundStyle(palette.primaryText)

            HStack(spacing: 12) {
                content()
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 72)
            .glassEffect(
                isFocused
                    ? Glass.regular.tint(palette.selectionAccent.opacity(0.16)).interactive()
                    : Glass.regular.interactive(),
                in: RoundedRectangle(cornerRadius: JobBridgeTokens.controlCornerRadius, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: JobBridgeTokens.controlCornerRadius, style: .continuous)
                    .strokeBorder(isFocused ? palette.selectionAccent.opacity(0.55) : palette.controlStroke, lineWidth: 1)
            }
            .glassEffectTransition(.materialize)

            Text(caption)
                .font(.body.weight(.medium))
                .foregroundStyle(palette.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

struct JobBridgeStatusCard: View {
    let palette: JobBridgePalette
    let symbolName: String
    let title: LocalizedStringKey
    let message: LocalizedStringKey

    var body: some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: symbolName)
                .font(.title3.weight(.semibold))
                .foregroundStyle(palette.accent)
                .frame(width: 30, height: 30)

            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(palette.primaryText)

                Text(message)
                    .font(.body.weight(.medium))
                    .foregroundStyle(palette.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .glassEffect(Glass.regular.tint(palette.accent.opacity(0.10)).interactive(), in: RoundedRectangle(cornerRadius: JobBridgeTokens.controlCornerRadius, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: JobBridgeTokens.controlCornerRadius, style: .continuous)
                .strokeBorder(palette.controlStroke, lineWidth: 1)
        }
        .glassEffectTransition(.materialize)
    }
}

struct JobBridgeActionButton: View {
    enum Role {
        case primary
        case secondary
    }

    let palette: JobBridgePalette
    let title: LocalizedStringKey
    let role: Role
    let isEnabled: Bool
    let action: () -> Void

    private var shape: Capsule {
        Capsule()
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.title3.weight(.semibold))
                .foregroundStyle(textColor)
                .minimumScaleFactor(0.86)
                .lineLimit(1)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 18)
                .frame(height: 60)
                .contentShape(shape)
                .glassEffect(glassStyle, in: shape)
                .overlay {
                    shape
                        .strokeBorder(borderColor, lineWidth: 1)
                }
                .overlay {
                    shape
                        .strokeBorder(Color.white.opacity(role == .primary ? 0.18 : 0.08), lineWidth: 0.5)
                        .blendMode(.plusLighter)
                }
                .overlay(alignment: .top) {
                    shape
                        .trim(from: 0.05, to: 0.45)
                        .stroke(Color.white.opacity(role == .primary ? 0.26 : 0.14), lineWidth: 1)
                        .blur(radius: 0.5)
                        .padding(.horizontal, 18)
                        .padding(.top, 5)
                        .allowsHitTesting(false)
                }
        }
        .buttonStyle(JobBridgePressableStyle())
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.72)
        .shadow(color: buttonShadow, radius: role == .primary ? 22 : 10, x: 0, y: role == .primary ? 12 : 8)
        .glassEffectTransition(.materialize)
    }

    private var glassStyle: Glass {
        switch role {
        case .primary:
            return Glass.regular.tint((isEnabled ? palette.primaryButtonTint : palette.disabledAccent).opacity(0.82)).interactive(isEnabled)
        case .secondary:
            return Glass.regular.tint(Color.white.opacity(palette.isDarkMode ? 0.02 : 0.08)).interactive(isEnabled)
        }
    }

    private var textColor: Color {
        switch role {
        case .primary:
            return isEnabled ? .white : palette.disabledText
        case .secondary:
            return palette.primaryText
        }
    }

    private var borderColor: Color {
        switch role {
        case .primary:
            return palette.primaryButtonStroke
        case .secondary:
            return palette.controlStroke
        }
    }

    private var buttonShadow: Color {
        switch role {
        case .primary:
            return isEnabled ? palette.primaryButtonShadow : palette.primaryButtonShadow.opacity(0.30)
        case .secondary:
            return Color.black.opacity(0.08)
        }
    }
}

struct EntryActionRow: View {
    let palette: JobBridgePalette
    let secondaryTitle: LocalizedStringKey
    let secondaryAction: () -> Void
    let primaryTitle: LocalizedStringKey
    let primaryAction: () -> Void
    let primaryEnabled: Bool

    var body: some View {
        ViewThatFits {
            HStack(spacing: 14) {
                JobBridgeActionButton(
                    palette: palette,
                    title: secondaryTitle,
                    role: .secondary,
                    isEnabled: true,
                    action: secondaryAction
                )

                JobBridgeActionButton(
                    palette: palette,
                    title: primaryTitle,
                    role: .primary,
                    isEnabled: primaryEnabled,
                    action: primaryAction
                )
            }

            VStack(spacing: 14) {
                JobBridgeActionButton(
                    palette: palette,
                    title: primaryTitle,
                    role: .primary,
                    isEnabled: primaryEnabled,
                    action: primaryAction
                )

                JobBridgeActionButton(
                    palette: palette,
                    title: secondaryTitle,
                    role: .secondary,
                    isEnabled: true,
                    action: secondaryAction
                )
            }
        }
    }
}
