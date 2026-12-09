//
//  HomeView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

private struct PreViewCustomerRepositary: CustomerRepositary {
    func fetchCustomer() async throws -> Customer {
        return Customer(id: 101, name: "tester", email: "tester@gmail.com", userName: "tester4u426")
    }
}

private struct PreViewAccountRepositary: AccountRepositary {
    func fetchAccounts() async throws -> [Account] {
        let sample = Account(id: "acc-1234", type: .savings, lastFour: "1234", balance: 1234.56)
        
        return [sample]
    }
}


struct HomeView: View {
    let viewModel: AccountSummaryViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                content
                    .padding(20)
            }
            .refreshable {
                await viewModel.refresh()
            }
            .navigationTitle("Home")
            .navigationDestination(for: Account.self) { AccountDetailView(account: $0) }
            .backgroundStyle(Color(.systemGroupedBackground))
        }
        .task {
            await viewModel.loadIfNeeded()
        }
    }
    
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            ProgressView("Loading your accounts…")
                .frame(maxWidth: .infinity, minHeight: 300)
        case .loaded(let summary):
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome back, \(summary.customer.name)")
                        .font(.title2.bold())
                        .accessibilityIdentifier("WelcomeLabel")
                    
                    Text("@\(summary.customer.userName)  ·  \(summary.customer.email)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                
                ForEach(summary.accounts) { account in
                    NavigationLink(value: account) { AccountRow(account: account) }
                        .buttonStyle(.plain)
                }

                
            }
        case .failed(let message):
            ErrorStateView(message: message) {
                Task {
                    await viewModel.retry()
                }
            }
        }
    }
    
}

struct AccountRow: View {
    let account: Account

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: account.type.systemImage)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(account.type.rawValue)
                    .font(.headline)
                Text(account.maskedNumber)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
           VStack(alignment: .trailing, spacing: 2) {
                Text(account.formattedBalance)
                   .font(.headline)
                Text("Available")
                   .font(.caption)
                   .foregroundStyle(.secondary)
            }
            
            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundStyle(.tertiary)
                .accessibilityHidden(true)
            
        }
        .padding()
        .background(Color(.systemGray), in: RoundedRectangle(cornerRadius: 14))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(account.type.rawValue), \(account.spokenNumber), available balance \(account.formattedBalance)")
        .accessibilityHint("Opens account details")
    }
}

#Preview {
    let customerRepositary = PreViewCustomerRepositary()
    let accountRepositary = PreViewAccountRepositary()
    let accountSummaryViewModel = AccountSummaryViewModel(customerRepositary: customerRepositary, accountRepositary: accountRepositary)
    HomeView(viewModel: accountSummaryViewModel)
}
