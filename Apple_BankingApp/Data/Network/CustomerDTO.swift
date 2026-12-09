//
//  CustomerDTO.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

struct CustomerDTO: Decodable {
    let id: Int
    let username: String
    let email: String
    let name: String
    
    func toDomain() -> Customer {
        Customer(id: id, name: name, email: email, userName: username)
    }
}
