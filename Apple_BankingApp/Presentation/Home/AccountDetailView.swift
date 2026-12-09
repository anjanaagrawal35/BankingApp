//
//  AccountDetailView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

struct AccountDetailView: View {
    let account: Account
    
    var body: some View {
        List {
            LabeledContent("Type", value: account.type.rawValue)
            LabeledContent("Account Number", value: account.maskedNumber)
            LabeledContent("Available Balance", value: account.formattedBalance)
        }
        .navigationTitle(account.type.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview("Sample Account Detail") {
    let sample = Account(
        id: "acc-1234",
        type: .savings,
        lastFour: "1234",
        balance: 1234.56,
        currencyCode: "GBP"
    )
    return AccountDetailView(account: sample)
}
