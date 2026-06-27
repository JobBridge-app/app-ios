//
//  JobBridgeSessionStore.swift
//  app-ios
//
//  Created by Codex on 26.06.26.
//

import Foundation
import Combine
import Supabase

struct JobBridgeUserProfile: Equatable, Sendable {
    let id: UUID
    let fullName: String?
    let email: String?

    var displayName: String? {
        fullName?.trimmedNonEmpty ?? email?.trimmedNonEmpty
    }
}

@MainActor
final class JobBridgeSessionStore: ObservableObject {
    enum SessionState: Equatable {
        case loading
        case signedOut
        case signedIn
    }

    @Published private(set) var state: SessionState = .loading
    @Published private(set) var user: User?
    @Published private(set) var profile: JobBridgeUserProfile?
    @Published private(set) var isAuthenticating = false
    @Published private(set) var isSigningOut = false
    @Published var authenticationErrorMessage: String?

    private let client: SupabaseClient
    private var didBootstrap = false

    init(client: SupabaseClient = JobBridgeSupabaseClient.shared) {
        self.client = client
    }

    var isSignedIn: Bool {
        state == .signedIn && user != nil
    }

    var isLoading: Bool {
        state == .loading
    }

    var displayName: String {
        profile?.displayName
            ?? metadataDisplayName
            ?? user?.email?.trimmedNonEmpty
            ?? "JobBridge"
    }

    func bootstrap() async {
        guard !didBootstrap else { return }
        didBootstrap = true

        if let currentSession = client.auth.currentSession {
            apply(user: currentSession.user, profile: nil)
        }

        do {
            let session = try await client.auth.session
            await apply(session: session)
        } catch {
            if user == nil {
                clearSession()
            }
        }
    }

    func signIn(email: String, password: String) async {
        guard !isAuthenticating else { return }

        let normalizedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !normalizedEmail.isEmpty, !password.isEmpty else { return }

        isAuthenticating = true
        authenticationErrorMessage = nil

        do {
            let session = try await client.auth.signIn(
                email: normalizedEmail,
                password: password
            )
            await apply(session: session)
        } catch {
            authenticationErrorMessage = readableAuthenticationMessage(from: error)
        }

        isAuthenticating = false
    }

    func signOut() async {
        guard !isSigningOut else { return }

        isSigningOut = true
        authenticationErrorMessage = nil

        do {
            try await client.auth.signOut()
        } catch {
            authenticationErrorMessage = "Die Abmeldung konnte nicht vollstaendig bestaetigt werden. Lokal bist du abgemeldet."
        }

        clearSession()
        isSigningOut = false
    }

    func clearAuthenticationError() {
        authenticationErrorMessage = nil
    }

    private func apply(session: Session) async {
        let loadedProfile = try? await fetchProfile(for: session.user.id)
        apply(user: session.user, profile: loadedProfile)
    }

    private func apply(user: User, profile: JobBridgeUserProfile?) {
        self.user = user
        self.profile = profile
        state = .signedIn
    }

    private func clearSession() {
        user = nil
        profile = nil
        state = .signedOut
    }

    private func fetchProfile(for userID: UUID) async throws -> JobBridgeUserProfile {
        struct ProfileRow: Decodable {
            let id: UUID
            let fullName: String?
            let email: String?

            enum CodingKeys: String, CodingKey {
                case id
                case fullName = "full_name"
                case email
            }
        }

        let response: PostgrestResponse<ProfileRow> = try await client
            .from("profiles")
            .select("id, full_name, email")
            .eq("id", value: userID.uuidString)
            .single()
            .execute()

        return JobBridgeUserProfile(
            id: response.value.id,
            fullName: response.value.fullName,
            email: response.value.email
        )
    }

    private var metadataDisplayName: String? {
        guard let user else { return nil }

        return [
            "full_name",
            "name",
            "display_name",
            "first_name"
        ]
        .compactMap { user.userMetadata[$0]?.stringValue?.trimmedNonEmpty }
        .first
    }

    private func readableAuthenticationMessage(from error: Error) -> String {
        let rawMessage = String(describing: error).lowercased()

        if rawMessage.contains("invalid login credentials") || rawMessage.contains("invalid credentials") {
            return "E-Mail oder Passwort ist nicht korrekt."
        }

        if rawMessage.contains("email not confirmed") || rawMessage.contains("email_not_confirmed") {
            return "Bitte bestaetige zuerst deine E-Mail-Adresse."
        }

        if rawMessage.contains("network") || rawMessage.contains("timed out") || rawMessage.contains("offline") {
            return "Die Verbindung zur JobBridge-Datenbank ist gerade nicht erreichbar."
        }

        return "Die Anmeldung ist fehlgeschlagen. Pruefe deine Daten und versuche es erneut."
    }
}

private extension String {
    var trimmedNonEmpty: String? {
        let value = trimmingCharacters(in: .whitespacesAndNewlines)
        return value.isEmpty ? nil : value
    }
}
