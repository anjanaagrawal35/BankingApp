//
//  AuthError.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

enum AuthError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials
    
    var errorDescription: String? {
        switch self {
        case .emptyUsername: "Please enter your username."
        case .emptyPassword: "Please enter your password."
        case .invalidCredentials: "Incorrect username or password. Please try again."
        }
    }
}

enum CredentialsValidator {
    static func validate(username: String, password: String) -> AuthError? {
        if username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { return .emptyUsername }
        if password.isEmpty { return .emptyPassword }
        return nil
    }
}
