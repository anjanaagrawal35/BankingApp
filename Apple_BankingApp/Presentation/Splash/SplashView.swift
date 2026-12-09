//
//  SplashView.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import SwiftUI

struct SplashView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "applelogo")
                .font(.system(size: 64))
            Text("Apple Bank")
                .font(.title.bold())
        }
        .backgroundStyle(Color(.systemBackground))
    }
}

#Preview {
    SplashView()
}
