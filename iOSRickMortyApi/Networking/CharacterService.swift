//
//  CharacterService.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

// Networking/CharacterService.swift
import Foundation

protocol CharacterServiceProtocol {
    func search(name: String?, page: Int?) async throws -> APIResponse<Character>
}

struct CharacterService: CharacterServiceProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol = APIClient()) {
        self.client = client
    }

    func search(name: String?, page: Int? = nil) async throws -> APIResponse<Character> {
        var q: [String: String] = [:]
        if let name, !name.isEmpty { q["name"] = name }
        if let page { q["page"] = String(page) }
        return try await client.get("character", query: q)
    }
}
