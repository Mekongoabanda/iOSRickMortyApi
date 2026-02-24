//
//  APIClient.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

// Networking/APIClient.swift
import Foundation

protocol APIClientProtocol {
    func get<T: Decodable>(_ path: String, query: [String: String]) async throws -> T
}

struct APIClient: APIClientProtocol {
    let baseURL = URL(string: "https://rickandmortyapi.com/api")!
    let session: URLSession = .shared

    func get<T: Decodable>(_ path: String, query: [String: String] = [:]) async throws -> T {
        var components = URLComponents(
            url: baseURL.appendingPathComponent(path), resolvingAgainstBaseURL: false)!
        if !query.isEmpty {
            components.queryItems = query.map { URLQueryItem(name: $0.key, value: $0.value) }
        }
        guard let url = components.url else { throw URLError(.badURL) }

        let (data, response) = try await session.data(from: url)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(T.self, from: data)
    }
}
