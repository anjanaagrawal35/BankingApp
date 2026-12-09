//
//  ProfileView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

struct ProfileView: View {
    let viewModel: AccountSummaryViewModel
    let onLogout: () -> Void
    
    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView()
                case .failed(let message):
                    ErrorStateView(message: message, retry:{
                        Task {
                            await viewModel.retry()
                        }
                    })
                    
                case .loaded(let summary):
                    List {
                        Section("Customer") {
                            LabeledContent("Name", value: summary.customer.name)
                            LabeledContent("User Name", value: summary.customer.userName)
                            LabeledContent("Email", value: summary.customer.email)
                        }
                        
                        Section {
                            Button("Log out", role: .destructive, action: onLogout)
                        }
                    }
                }
            }
            .navigationTitle("Profile")
        }
        .task {
            await viewModel.loadIfNeeded()
        }
    }
}

//#Preview {
//    ProfileView()
//}
