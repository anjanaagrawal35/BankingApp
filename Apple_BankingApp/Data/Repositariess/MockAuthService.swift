//
//  MockAuthService.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//
import Foundation

struct MockAuthService: AuthService {
    func login(_ userName: String, _ password: String) async throws {
        let name = userName.trimmingCharacters(in: .whitespaces)
        
        guard name == "testuser", password == "Password123" else {
            throw AuthError.invalidCredentials
        }
    }
}
