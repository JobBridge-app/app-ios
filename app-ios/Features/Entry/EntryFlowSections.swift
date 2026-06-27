//
//  EntryFlowSections.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import SwiftUI

struct EntryFlowHeader: View {
    let stage: EntryFlowModel.Stage
    let palette: JobBridgePalette
    let stageTransition: AnyTransition

    var body: some View {
        ViewThatFits(in: .horizontal) {
            headerRow(metrics: metrics(for: .regular))
                .fixedSize(horizontal: true, vertical: false)

            headerRow(metrics: metrics(for: .compact))
        }
        .frame(maxWidth: JobBridgeTokens.headerContentMaxWidth, alignment: .leading)
        .frame(maxWidth: .infinity, alignment: .center)
    }

    private func headerRow(metrics: EntryHeaderMetrics) -> some View {
        HStack(alignment: .center, spacing: metrics.spacing) {
            JobBridgeLogoBadge(palette: palette, size: metrics.logoSize)
            headerText(metrics: metrics)
        }
    }

    private func headerText(metrics: EntryHeaderMetrics) -> some View {
        ZStack(alignment: .leading) {
            switch stage {
            case .welcome:
                EntryHeaderTextGroup(
                    palette: palette,
                    title: "JobBridge",
                    subtitle: "Sichere Taschengeldjobs. Klare Aufträge. Verifizierte Auftraggeber.",
                    metrics: metrics
                )
                .transition(stageTransition)
            case .routeSelection:
                EntryHeaderTextGroup(
                    palette: palette,
                    title: "Schon bei JobBridge?",
                    subtitle: "Damit wir dich richtig weiterleiten können.",
                    metrics: metrics
                )
                .transition(stageTransition)
            case .login:
                EntryHeaderTextGroup(
                    palette: palette,
                    title: "Dein Konto",
                    subtitle: "Für Sicherheit und Identifikation erforderlich.",
                    metrics: metrics
                )
                .transition(stageTransition)
            case .registerPlaceholder:
                EntryHeaderTextGroup(
                    palette: palette,
                    title: "Konto erstellen",
                    subtitle: "Starte deine Registrierung sicher im JobBridge-Bereich.",
                    metrics: metrics
                )
                .transition(stageTransition)
            }
        }
        .frame(maxWidth: metrics.textMaxWidth, alignment: .leading)
    }

    private func metrics(for base: EntryHeaderMetrics) -> EntryHeaderMetrics {
        switch stage {
        case .routeSelection:
            base.routeSelectionVariant
        case .registerPlaceholder:
            base.registerVariant
        default:
            base
        }
    }
}

private struct EntryHeaderMetrics {
    let logoSize: CGFloat
    let spacing: CGFloat
    let textMaxWidth: CGFloat
    let titleFont: Font
    let subtitleFont: Font

    static let regular = EntryHeaderMetrics(
        logoSize: 94,
        spacing: 20,
        textMaxWidth: 420,
        titleFont: .system(.largeTitle, design: .default).weight(.bold),
        subtitleFont: .title3.weight(.medium)
    )

    static let compact = EntryHeaderMetrics(
        logoSize: 78,
        spacing: 14,
        textMaxWidth: 260,
        titleFont: .system(size: 30, weight: .bold, design: .default),
        subtitleFont: .system(size: 18, weight: .medium, design: .default)
    )

    var routeSelectionVariant: EntryHeaderMetrics {
        EntryHeaderMetrics(
            logoSize: logoSize,
            spacing: spacing,
            textMaxWidth: textMaxWidth,
            titleFont: .system(size: 28, weight: .bold, design: .default),
            subtitleFont: subtitleFont
        )
    }

    var registerVariant: EntryHeaderMetrics {
        EntryHeaderMetrics(
            logoSize: max(logoSize - 8, 68),
            spacing: max(spacing - 2, 12),
            textMaxWidth: textMaxWidth,
            titleFont: .system(size: 29, weight: .bold, design: .default),
            subtitleFont: .system(size: 17, weight: .medium, design: .default)
        )
    }
}

struct EntryFlowStageContent: View {
    @ObservedObject var model: EntryFlowModel
    let palette: JobBridgePalette
    let stageTransition: AnyTransition
    let focusedField: FocusState<EntryFlowModel.LoginField?>.Binding
    let onLoginSubmit: () -> Void

    var body: some View {
        ZStack(alignment: .topLeading) {
            switch model.stage {
            case .welcome:
                WelcomeStageSection(palette: palette)
                    .transition(stageTransition)
            case .routeSelection:
                RouteSelectionStageSection(
                    selectedRoute: model.selectedRoute,
                    palette: palette,
                    onSelect: { route in
                        model.selectRoute(route)
                    }
                )
                .transition(stageTransition)
            case .login:
                LoginStageSection(
                    model: model,
                    palette: palette,
                    focusedField: focusedField,
                    onSubmit: onLoginSubmit
                )
                .transition(stageTransition)
            case .registerPlaceholder:
                RegisterPlaceholderStageSection(palette: palette)
                    .transition(stageTransition)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct EntryHeaderTextGroup: View {
    let palette: JobBridgePalette
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    let metrics: EntryHeaderMetrics

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(metrics.titleFont)
                .foregroundStyle(palette.primaryText)
                .minimumScaleFactor(0.90)
                .fixedSize(horizontal: false, vertical: true)

            Text(subtitle)
                .font(metrics.subtitleFont)
                .foregroundStyle(palette.secondaryText)
                .lineSpacing(2)
                .minimumScaleFactor(0.92)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, minHeight: metrics.logoSize, alignment: .leading)
    }
}

private struct WelcomeStageSection: View {
    let palette: JobBridgePalette

    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            Text("Finde passende Aufgaben in deiner Nähe und behalte Anmeldung, Status und Kommunikation an einem Ort.")
                .font(.title3.weight(.medium))
                .foregroundStyle(palette.secondaryText)
                .lineSpacing(2)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: JobBridgeTokens.narrativeContentMaxWidth, alignment: .center)
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

private struct RouteSelectionStageSection: View {
    let selectedRoute: EntryFlowModel.Route?
    let palette: JobBridgePalette
    let onSelect: (EntryFlowModel.Route) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            EntrySelectionCard(
                palette: palette,
                title: "Ich bin neu hier",
                subtitle: "Ich möchte ein JobBridge-Konto erstellen.",
                isSelected: selectedRoute == .newAccount
            ) {
                onSelect(.newAccount)
            }

            EntrySelectionCard(
                palette: palette,
                title: "Ich war schon hier",
                subtitle: "Ich möchte mich mit meinem Konto anmelden.",
                isSelected: selectedRoute == .existingAccount
            ) {
                onSelect(.existingAccount)
            }
        }
    }
}

private struct LoginStageSection: View {
    @ObservedObject var model: EntryFlowModel
    let palette: JobBridgePalette
    let focusedField: FocusState<EntryFlowModel.LoginField?>.Binding
    let onSubmit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            JobBridgeInputSection(
                palette: palette,
                title: "E-Mail-Adresse",
                caption: "Für Sicherheit und Identifikation erforderlich.",
                isFocused: focusedField.wrappedValue == .email
            ) {
                TextField(
                    "",
                    text: $model.email,
                    prompt: Text("deine@email.de")
                        .foregroundStyle(palette.placeholderText)
                )
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.emailAddress)
                .submitLabel(.next)
                .focused(focusedField, equals: .email)
                .onSubmit {
                    focusedField.wrappedValue = .password
                }
                .foregroundStyle(palette.primaryText)
                .font(.title3)
            }

            JobBridgeInputSection(
                palette: palette,
                title: "Passwort",
                caption: "Schützt deinen Zugang.",
                isFocused: focusedField.wrappedValue == .password
            ) {
                Group {
                    if model.isPasswordRevealed {
                        TextField(
                            "",
                            text: $model.password,
                            prompt: Text("Dein Passwort")
                                .foregroundStyle(palette.placeholderText)
                        )
                    } else {
                        SecureField(
                            "",
                            text: $model.password,
                            prompt: Text("Dein Passwort")
                                .foregroundStyle(palette.placeholderText)
                        )
                    }
                }
                .textContentType(.password)
                .submitLabel(.go)
                .focused(focusedField, equals: .password)
                .onSubmit {
                    onSubmit()
                }
                .foregroundStyle(palette.primaryText)
                .font(.title3)

                Button {
                    withAnimation(.easeInOut(duration: 0.18)) {
                        model.isPasswordRevealed.toggle()
                    }
                } label: {
                    Image(systemName: model.isPasswordRevealed ? "eye.slash.fill" : "eye.fill")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(palette.secondaryText)
                        .frame(width: 44, height: 44)
                        .contentShape(Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(model.isPasswordRevealed ? "Passwort verbergen" : "Passwort anzeigen")
            }
        }
    }
}

private struct RegisterPlaceholderStageSection: View {
    let palette: JobBridgePalette

    var body: some View {
        VStack(alignment: .center, spacing: 18) {
            Text("Wir öffnen dafür den sicheren JobBridge-Bereich. Danach kannst du dich hier direkt anmelden.")
                .font(.title3.weight(.semibold))
                .foregroundStyle(palette.primaryText)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            Label("app.jobbridge.app", systemImage: "safari")
                .font(.headline.weight(.semibold))
                .foregroundStyle(palette.accent)
                .padding(.horizontal, 18)
                .padding(.vertical, 12)
                .glassEffect(
                    Glass.regular.tint(palette.accent.opacity(0.08)),
                    in: Capsule()
                )
                .overlay {
                    Capsule()
                        .strokeBorder(palette.controlStroke, lineWidth: 1)
                }
                .glassEffectTransition(.materialize)
        }
        .frame(maxWidth: JobBridgeTokens.narrativeContentMaxWidth, alignment: .center)
        .frame(maxWidth: .infinity, alignment: .center)
    }
}
