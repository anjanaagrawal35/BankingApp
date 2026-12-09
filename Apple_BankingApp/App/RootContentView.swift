//
//  RootContentView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

struct RootContentView: View {
    let container: AppContainer
    let session: SessionStore
    
    var body: some View {
        ZStack {
            switch session.currentState {
            case .launching:
                SplashView()
                    .transition(.opacity)
            case .loggedIn:
                MainTabView(container: container) {
                    session.didLogout()
                }
                .transition(.opacity)
            case .loggedOut:
                LoginView(vm: container.makeLoginViewModel(onSuccess: {
                    session.didLogin()
                }))
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: session.currentState)
        .task { session.bootStrap() }
    }
}

//#Preview {
//    RootContentView(container: app, session: <#SessionStore#>)
//}
