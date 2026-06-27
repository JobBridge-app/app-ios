//
//  EntryFlowView.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import SwiftUI

struct EntryFlowView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.displayScale) private var displayScale
    @Environment(\.openURL) private var openURL
    @EnvironmentObject private var sessionStore: JobBridgeSessionStore

    @StateObject private var model = EntryFlowModel()
    @FocusState private var focusedField: EntryFlowModel.LoginField?

    private var palette: JobBridgePalette {
        JobBridgePalette(colorScheme: colorScheme)
    }

    private let registrationWebsiteURL = URL(string: "https://app.jobbridge.app")!

    private var stageTransition: AnyTransition {
        if reduceMotion {
            return .opacity
        }

        let insertionEdge: Edge = model.movingForward ? .trailing : .leading
        let removalEdge: Edge = model.movingForward ? .leading : .trailing

        return .asymmetric(
            insertion: .move(edge: insertionEdge)
                .combined(with: .opacity)
                .combined(with: .scale(scale: 0.985)),
            removal: .move(edge: removalEdge)
                .combined(with: .opacity)
        )
    }

    private var stageAnimation: Animation {
        reduceMotion
            ? .easeInOut(duration: 0.16)
            : .snappy(duration: 0.34, extraBounce: 0.02)
    }

    private var loginAlertBinding: Binding<Bool> {
        Binding(
            get: { sessionStore.authenticationErrorMessage != nil },
            set: { isPresented in
                if !isPresented {
                    sessionStore.clearAuthenticationError()
                }
            }
        )
    }

    private var loginPrimaryTitle: LocalizedStringKey {
        sessionStore.isAuthenticating ? "Anmelden..." : "Anmelden"
    }

    var body: some View {
        GeometryReader { proxy in
            let layout = EntryFlowLayout(proxy: proxy, displayScale: displayScale)

            ZStack {
                JobBridgeBackdrop(palette: palette)
                    .frame(width: layout.viewportWidth, height: layout.viewportHeight)

                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 0) {
                        HStack(spacing: 0) {
                            Spacer(minLength: 0)

                            stageShell
                                .frame(width: layout.shellWidth)

                            Spacer(minLength: 0)
                        }
                        .frame(width: layout.viewportWidth, alignment: .center)
                    }
                    .frame(width: layout.viewportWidth, alignment: .center)
                    .frame(
                        minHeight: layout.minimumContentHeight,
                        alignment: .center
                    )
                    .padding(.vertical, layout.verticalInset)
                }
                .frame(width: layout.viewportWidth, height: layout.viewportHeight, alignment: .center)
                .contentMargins(.horizontal, 0, for: .scrollContent)
                .contentMargins(.horizontal, 0, for: .scrollIndicators)
                .scrollBounceBehavior(.basedOnSize)
            }
            .frame(width: layout.viewportWidth, height: layout.viewportHeight, alignment: .center)
            .background(palette.backgroundBase)
            .clipped()
        }
        .ignoresSafeArea()
        .sensoryFeedback(.selection, trigger: model.stage)
        .sensoryFeedback(.selection, trigger: model.selectedRoute)
        .sensoryFeedback(.success, trigger: sessionStore.isSignedIn)
        .alert("Anmeldung fehlgeschlagen", isPresented: loginAlertBinding) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(sessionStore.authenticationErrorMessage ?? "Bitte versuche es erneut.")
        }
        .animation(stageAnimation, value: model.selectedRoute)
        .onChange(of: model.stage) { _, newStage in
            if newStage == .login {
                DispatchQueue.main.async {
                    focusedField = .email
                }
            } else {
                focusedField = nil
            }
        }
    }

    private var stageShell: some View {
        VStack(alignment: .leading, spacing: JobBridgeTokens.shellSpacing) {
            EntryFlowHeader(
                stage: model.stage,
                palette: palette,
                stageTransition: stageTransition
            )

            EntryFlowStageContent(
                model: model,
                palette: palette,
                stageTransition: stageTransition,
                focusedField: $focusedField,
                onLoginSubmit: submitLogin
            )

            stageActions
        }
        .padding(.horizontal, JobBridgeTokens.shellHorizontalPadding)
        .padding(.vertical, JobBridgeTokens.shellVerticalPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: JobBridgeTokens.shellCornerRadius, style: .continuous)
                .fill(palette.shellFill)
                .overlay {
                    RoundedRectangle(cornerRadius: JobBridgeTokens.shellCornerRadius, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    palette.shellHighlight,
                                    .clear,
                                    palette.shellLowlight
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                .overlay {
                    RoundedRectangle(cornerRadius: JobBridgeTokens.shellCornerRadius, style: .continuous)
                        .strokeBorder(palette.shellStroke, lineWidth: 1)
                }
                .shadow(color: palette.shellShadow, radius: 28, x: 0, y: 22)
        }
        .overlay(alignment: .topLeading) {
            Circle()
                .fill(palette.highlight.opacity(palette.isDarkMode ? 0.10 : 0.06))
                .frame(width: 160, height: 160)
                .blur(radius: 42)
                .offset(x: -26, y: -40)
                .allowsHitTesting(false)
        }
    }

    @ViewBuilder
    private var stageActions: some View {
        switch model.stage {
        case .welcome:
            JobBridgeActionButton(
                palette: palette,
                title: "Jetzt starten",
                role: .primary,
                isEnabled: true,
                action: {
                    transition(to: .routeSelection, direction: .forward)
                }
            )

        case .routeSelection:
            EntryActionRow(
                palette: palette,
                secondaryTitle: "Zurück",
                secondaryAction: {
                    transition(to: .welcome, direction: .backward)
                },
                primaryTitle: "Weiter",
                primaryAction: continueRouteSelection,
                primaryEnabled: model.selectedRoute != nil
            )

        case .login:
            EntryActionRow(
                palette: palette,
                secondaryTitle: "Zurück",
                secondaryAction: {
                    transition(to: .routeSelection, direction: .backward)
                },
                primaryTitle: loginPrimaryTitle,
                primaryAction: submitLogin,
                primaryEnabled: model.isLoginEnabled && !sessionStore.isAuthenticating
            )

        case .registerPlaceholder:
            EntryActionRow(
                palette: palette,
                secondaryTitle: "Zurück",
                secondaryAction: {
                    transition(to: .routeSelection, direction: .backward)
                },
                primaryTitle: "Im Browser öffnen",
                primaryAction: openRegistrationWebsite,
                primaryEnabled: true
            )
        }
    }

    private func continueRouteSelection() {
        guard let nextStage = model.nextStageFromSelection else { return }
        transition(to: nextStage, direction: .forward)
    }

    private func submitLogin() {
        guard model.isLoginEnabled, !sessionStore.isAuthenticating else { return }

        focusedField = nil

        Task {
            await sessionStore.signIn(
                email: model.email,
                password: model.password
            )
        }
    }

    private func transition(to stage: EntryFlowModel.Stage, direction: TransitionDirection) {
        focusedField = nil

        withAnimation(stageAnimation) {
            switch direction {
            case .forward:
                model.goForward(to: stage)
            case .backward:
                model.goBackward(to: stage)
            }
        }
    }

    private func openRegistrationWebsite() {
        openURL(registrationWebsiteURL)
    }

}

private enum TransitionDirection {
    case forward
    case backward
}

private struct EntryFlowLayout {
    let viewportWidth: CGFloat
    let viewportHeight: CGFloat
    let horizontalInset: CGFloat
    let verticalInset: CGFloat
    let shellWidth: CGFloat
    let minimumContentHeight: CGFloat

    init(proxy: GeometryProxy, displayScale: CGFloat) {
        self.viewportWidth = EntryFlowLayout.aligned(proxy.size.width, displayScale: displayScale)
        self.viewportHeight = EntryFlowLayout.aligned(proxy.size.height, displayScale: displayScale)

        self.horizontalInset = EntryFlowLayout.adaptiveInset(
            viewportWidth * 0.052,
            minimum: JobBridgeTokens.screenHorizontalPaddingMin,
            maximum: JobBridgeTokens.screenHorizontalPaddingMax,
            displayScale: displayScale
        )
        self.verticalInset = EntryFlowLayout.adaptiveInset(
            viewportHeight * 0.031,
            minimum: JobBridgeTokens.screenVerticalPaddingMin,
            maximum: JobBridgeTokens.screenVerticalPaddingMax,
            displayScale: displayScale
        )

        let availableWidth = max(viewportWidth - (horizontalInset * 2), 0)

        self.shellWidth = EntryFlowLayout.aligned(
            min(JobBridgeTokens.shellMaxWidth, availableWidth),
            displayScale: displayScale
        )
        self.minimumContentHeight = EntryFlowLayout.aligned(
            max(viewportHeight - (verticalInset * 2), 0),
            displayScale: displayScale
        )
    }

    private static func adaptiveInset(
        _ value: CGFloat,
        minimum: CGFloat,
        maximum: CGFloat,
        displayScale: CGFloat
    ) -> CGFloat {
        aligned(min(max(value, minimum), maximum), displayScale: displayScale)
    }

    private static func aligned(_ value: CGFloat, displayScale: CGFloat) -> CGFloat {
        guard displayScale > 0 else { return value }
        return (value * displayScale).rounded(.down) / displayScale
    }
}

#if !NO_PREVIEWS
#Preview("Dark") {
    EntryFlowView()
        .preferredColorScheme(.dark)
        .environmentObject(JobBridgeSessionStore())
}

#Preview("Light") {
    EntryFlowView()
        .preferredColorScheme(.light)
        .environmentObject(JobBridgeSessionStore())
}

#Preview("Accessibility") {
    EntryFlowView()
        .preferredColorScheme(.dark)
        .environment(\.dynamicTypeSize, .accessibility2)
        .environmentObject(JobBridgeSessionStore())
}
#endif
