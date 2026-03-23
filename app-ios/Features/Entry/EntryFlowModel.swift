//
//  EntryFlowModel.swift
//  app-ios
//
//  Created by rezan on 23.03.26.
//

import Foundation
import Combine

@MainActor
final class EntryFlowModel: ObservableObject {
    enum Stage: Hashable {
        case welcome
        case routeSelection
        case login
        case registerPlaceholder
    }

    enum Route: Hashable {
        case newAccount
        case existingAccount
    }

    enum LoginField: Hashable {
        case email
        case password
    }

    @Published var stage: Stage = .welcome
    @Published var selectedRoute: Route?
    @Published var email = ""
    @Published var password = ""
    @Published var isPasswordRevealed = false
    @Published var movingForward = true
    @Published var showsLoginAlert = false

    var isLoginEnabled: Bool {
        !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !password.isEmpty
    }

    var nextStageFromSelection: Stage? {
        switch selectedRoute {
        case .newAccount:
            return .registerPlaceholder
        case .existingAccount:
            return .login
        case nil:
            return nil
        }
    }

    func selectRoute(_ route: Route) {
        selectedRoute = route
    }

    func goForward(to stage: Stage) {
        movingForward = true
        self.stage = stage
    }

    func goBackward(to stage: Stage) {
        movingForward = false
        self.stage = stage
    }

    func submitLogin() {
        guard isLoginEnabled else { return }
        showsLoginAlert = true
    }
}
