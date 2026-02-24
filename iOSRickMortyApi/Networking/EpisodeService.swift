//
//  EpisodeService.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

// Networking/LocationService.swift
import Foundation

protocol EpisodeServiceProtocol {
    func search(name: String?, page: Int?) async throws -> APIResponse<Episode>
}

struct EpisodeService: EpisodeServiceProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol = APIClient()) {
        self.client = client
    }

    func search(name: String?, page: Int? = nil) async throws -> APIResponse<Episode> {
        var q: [String: String] = [:]
        if let name, !name.isEmpty { q["name"] = name }
        if let page { q["page"] = String(page) }
        return try await client.get("episode", query: q)
    }
}
