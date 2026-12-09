//
//  MockUserRepositary.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

struct MockRemoteCustomerRepositary: CustomerRepositary {
    
    private let client: HTTPClient
    private let url: URL
    
    init(client: HTTPClient, url: URL = URL(string: "https://jsonplaceholder.typicode.com/users")!) {
        self.client = client
        self.url = url
    }
    
    func fetchCustomer() async throws -> Customer {
        let users: [CustomerDTO] = try await client.get(url)
        guard let first = users.first else { throw NetworkError.noData }
        return first.toDomain()
    }    
}
