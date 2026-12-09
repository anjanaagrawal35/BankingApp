//
//  AppContainer.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

struct AppContainer {
    let authService: AuthService
    let customerRepositary: CustomerRepositary
    let accountRepositary: AccountRepositary
    
    static func create() -> AppContainer {
        if ProcessInfo.processInfo.arguments.contains("ui-test") {
            return AppContainer(authService: MockAuthService(), customerRepositary: StubCustomerRepository(), accountRepositary: MockAccountRepositary())
        }
        
        return AppContainer(authService: MockAuthService(), customerRepositary: MockRemoteCustomerRepositary(client: URLSessionHttpCleint()), accountRepositary: MockAccountRepositary())
    }
    
    @MainActor
    func makeLoginViewModel(onSuccess: @escaping ()-> Void) -> LoginViewModel {
        LoginViewModel(authService: self.authService, onSucess: onSuccess)
    }
    
    @MainActor
    func makeSummaryViewModel() -> AccountSummaryViewModel {
        AccountSummaryViewModel(customerRepositary: self.customerRepositary, accountRepositary: self.accountRepositary)
    }
}

struct StubCustomerRepository: CustomerRepositary {
    func fetchCustomer() async throws -> Customer {
        return Customer(id: 1, name: "Leanne Graham", email: "Sincere@april.biz", userName: "Bret")
    }
}
