//
//  LoginView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

private struct PreviewAuthService: AuthService {
    func login(_ username: String, _ password: String) async throws { }
}

struct LoginView: View {
    @State var vm: LoginViewModel
    init(vm: LoginViewModel) { _vm = State(initialValue: vm) }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(spacing: 8) {
                    Image(systemName: "applelogo")
                        .font(.system(size: 44))
                    Text("Apple Banking")
                        .font(.largeTitle.bold())
                }
                .padding(.top, 48)

                VStack(spacing: 12) {
                    TextField("Username", text: $vm.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textContentType(.username)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("usernameField")
                    
                    SecureField("Password", text: $vm.password)
                        .textContentType(.password)
                        .textFieldStyle(.roundedBorder)
                        .accessibilityIdentifier("passwordField")

                    if let errorMessage = vm.errorMessage {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundStyle(Color(.systemRed))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .accessibilityIdentifier("errorLabel")

                    }
                    
                    Button {
                        Task { await vm.login() }
                    } label: {
                        Group {
                            if vm.isLoading { ProgressView() } else { Text("Log in") }
                        }
                        .frame(maxWidth: .infinity, minHeight: 28)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(vm.isLoading)
                    .accessibilityIdentifier("loginButton")

                    Text("Demo login: testuser / Password123")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    
                }
                .padding(24)
                
            }
            .scrollDismissesKeyboard(.interactively)
            .background(Color(.systemBackground))
        }
    }
}

#Preview {
    let auth = PreviewAuthService()
    let vm = LoginViewModel(authService: auth) { }
    return LoginView(vm: vm)
}
