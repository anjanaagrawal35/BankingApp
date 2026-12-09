//
//  Models.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

struct Customer: Equatable, Hashable {
    let id: Int
    let name: String
    let email: String
    let userName: String
}

enum AccountType: String, Hashable {
    case current = "Current Account"
    case savings = "Savings Account"
    case creditCard = "Credit Card"
    
    var systemImage: String {
        switch self {
        case .current: return "creditcard"
        case .savings: return "banknote"
        case .creditCard: return "creditcard.fill"
        }
    }
}

struct Account: Identifiable, Equatable, Hashable {
    let id: String
    let type: AccountType
    let lastFour: String
    let balance: Decimal
    
    var currencyCode: String = "GBP"
    
    var maskedNumber: String { "**** \(lastFour)" }
    
    var formattedBalance: String {
        balance.formatted(.currency(code: currencyCode).locale(Locale(identifier: "en_GB")))
    }
    
    var spokenNumber: String {
        "ending " + lastFour.map(String.init).joined(separator: " ")
    }
}

struct AccountSummary: Equatable {
    let customer: Customer
    let accounts: [Account]
}
