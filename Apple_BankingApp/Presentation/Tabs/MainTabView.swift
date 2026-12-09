//
//  MainTabView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

struct MainTabView: View {
    
    enum Tab: Hashable {
        case home, payments, cards, profile
    }
    
    @State private var selection: Tab = .home
    @State private var summaryViewModel: AccountSummaryViewModel
    
    private let onLogout: () -> Void
    
    init(container: AppContainer, onLogout: @escaping () -> Void) {
        _summaryViewModel = State(initialValue: container.makeSummaryViewModel())
        self.onLogout = onLogout
    }
    
    var body: some View {
        TabView(selection: $selection) {
            HomeView(viewModel: summaryViewModel)
                .tabItem { Label("Home", systemImage: "house") }
                .tag(Tab.home)
            
            PlaceholderView(title: "Payments", systemImage: "arrow.left.arrow.right")
                .tabItem { Label("Payments", systemImage: "arrow.left.arrow.right") }
                .tag(Tab.payments)
            
            PlaceholderView(title: "Cards", systemImage: "creditcard")
                .tabItem { Label("Cards", systemImage: "creditcard") }
                .tag(Tab.cards)
            
            ProfileView(viewModel: summaryViewModel, onLogout: onLogout)
                .tabItem { Label("Profile", systemImage: "person") }
                .tag(Tab.profile)
        }
    }
}

struct PlaceholderView: View {
    var title: String
    var systemImage: String
    
    var body: some View {
        NavigationStack {
            ContentUnavailableView(title, systemImage: systemImage, description: Text("Coming soon."))
                .navigationTitle(title)
        }
        
    }
}
