//
//  MockAccountRepositary.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

struct MockAccountRepositary: AccountRepositary {
    func fetchAccounts() async throws -> [Account] {
        [
            Account(id: "acc-1", type: .current, lastFour: "1234", balance: 5_250),
            Account(id: "acc-2", type: .savings, lastFour: "1234", balance: 12_750),
            Account(id: "acc-3", type: .creditCard, lastFour: "1234", balance: 1_200)
        ]
    }
    
    
}
