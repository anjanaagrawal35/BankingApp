//
//  Protocols.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

protocol AuthService {
    func login(_ userName: String, _ password: String) async throws
}

protocol CustomerRepositary {
    func fetchCustomer() async throws -> Customer
}

protocol AccountRepositary {
    func fetchAccounts() async throws -> [Account]
}
