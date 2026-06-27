//
//  ContentView.swift
//  app-ios
//
//  Created by Rezan Yalçin on 23.03.26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var sessionStore = JobBridgeSessionStore()

    var body: some View {
        Group {
            if sessionStore.isLoading {
                JobBridgeLoadingView()
            } else if sessionStore.isSignedIn {
                HomeView(
                    displayName: sessionStore.displayName,
                    isSigningOut: sessionStore.isSigningOut,
                    onSignOut: {
                        Task {
                            await sessionStore.signOut()
                        }
                    }
                )
            } else {
                EntryFlowView()
            }
        }
        .environmentObject(sessionStore)
        .task {
            await sessionStore.bootstrap()
        }
        .animation(.snappy(duration: 0.34, extraBounce: 0.02), value: sessionStore.state)
    }
}

private struct JobBridgeLoadingView: View {
    @Environment(\.colorScheme) private var colorScheme

    private var palette: JobBridgePalette {
        JobBridgePalette(colorScheme: colorScheme)
    }

    var body: some View {
        ZStack {
            JobBridgeBackdrop(palette: palette)

            VStack(spacing: 18) {
                JobBridgeLogoBadge(palette: palette, size: 88)
                ProgressView()
                    .tint(palette.accent)
            }
            .padding(28)
            .glassEffect(
                Glass.regular.tint(palette.accent.opacity(0.06)),
                in: RoundedRectangle(cornerRadius: 30, style: .continuous)
            )
        }
        .ignoresSafeArea()
    }
}

#if !NO_PREVIEWS
#Preview {
    ContentView()
}
#endif
