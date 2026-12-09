//
//  SessionStore.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class SessionStore {
    enum State {
        case launching
        case loggedOut
        case loggedIn
    }
    
    private(set) var currentState: State = .launching
    
    func didLogin() {
        currentState = .loggedIn
    }
    
    func didLogout() {
        currentState = .loggedOut
    }
    
    func bootStrap() {
        guard currentState == .launching else { return }
        currentState = .loggedOut
    }
}
