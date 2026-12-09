//
//  LoginViewModel.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation
import Observation

@MainActor
@Observable

final class LoginViewModel {
    var username = ""
    var password = ""
    
    private(set) var errorMessage: String?
    private(set) var isLoading: Bool = false
    
    private let authService: AuthService
    private let onSucess: () -> Void
    
    init(authService: AuthService, onSucess: @escaping () -> Void) {
        self.authService = authService
        self.onSucess = onSucess
    }
    
    func login() async {
        errorMessage = nil
        
        if let error = CredentialsValidator.validate(username: username, password: password) {
            errorMessage = error.errorDescription
            return
        }
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await authService.login(username, password)
            password = ""
            onSucess()
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? "Something went wrong. Please try again."
        }
    }
}
