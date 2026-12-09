//
//  HomeViewModel.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation
import Observation

enum LoadState<Value> {
    case idle
    case loading
    case loaded(Value)
    case failed(String)
}
extension LoadState: Equatable where Value: Equatable {}

@MainActor
@Observable
final class AccountSummaryViewModel {
    private(set) var state: LoadState<AccountSummary> = .idle
    
    private let customerRepositary: CustomerRepositary
    private let accountRepositary: AccountRepositary
    
    init(customerRepositary: CustomerRepositary, accountRepositary: AccountRepositary) {
        self.customerRepositary = customerRepositary
        self.accountRepositary = accountRepositary
    }
    
    func loadIfNeeded() async {
        guard case .idle = state else {
            return
        }

        await load(showSpinner: true)
    }
    
    func refresh() async {
        await load(showSpinner: false)
    }
    
    func retry() async {
        await load(showSpinner: true)
    }
    
    private func load(showSpinner: Bool) async {
        if showSpinner {
            state = .loading
        }
        
        do {
            async let customer = customerRepositary.fetchCustomer()
            async let accounts = accountRepositary.fetchAccounts()
            
            state = .loaded(try await AccountSummary(customer: customer, accounts: accounts))
        } catch is CancellationError { }
        catch let error as URLError where error.code == .cancelled {
            
        } catch {
            state = .failed((error as? LocalizedError)?.errorDescription ?? "Something went wrong. Please try again.")
        }
        
    }
}
