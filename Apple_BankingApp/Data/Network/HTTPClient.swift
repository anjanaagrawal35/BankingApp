//
//  HttpCleint.swift
//  Apple_BankingApp
//
//  Created by Anjana Agrawal on 09/12/26.
//

import Foundation

enum NetworkError: LocalizedError, Equatable {
    case offline
    case invalidResponse
    case badStatus(Int)
    case decoding
    case noData

    var errorDescription: String? {
        switch self {
        case .offline: return "You appear to be offline. Check your connection and try again."
        case .invalidResponse: return "The server sent an unexpected response."
        case .badStatus(let code): return "The server returned an error (\(code))."
        case .decoding: return "We could not read the data from the server."
        case .noData: return "No customer information was returned."
        }
    }
}

protocol HTTPClient {
    func get<T: Decodable>(_ url: URL) async throws -> T
}

struct URLSessionHttpCleint: HTTPClient {
    var session: URLSession = .shared
    var decoder: JSONDecoder = JSONDecoder()
    
    func get<T: Decodable>(_ url: URL) async throws -> T {
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(from: url)
        } catch let error as URLError where [.notConnectedToInternet, .networkConnectionLost].contains(error.code) {
            throw NetworkError.offline
        }
        
        guard let rs = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
        
        guard (200..<300).contains(rs.statusCode) else { throw NetworkError.badStatus(rs.statusCode) }
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            throw NetworkError.decoding
        }
    }
}
