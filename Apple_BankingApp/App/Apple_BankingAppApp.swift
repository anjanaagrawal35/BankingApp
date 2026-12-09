//
//  Apple_BankingAppApp.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 08/12/26.
//

import SwiftUI

@main
struct Apple_BankingAppApp: App {
    private let container = AppContainer.create()
    @State private var session = SessionStore()
    
    var body: some Scene {
        WindowGroup {
            RootContentView(container: container, session: session)
        }
    }
}
