//
//  Character.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

// Models/Character.swift
import Foundation

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let image: String
    let episode: [String]
    let location: LocationRef
    let origin: LocationRef
    let url: String
    let created: String

    struct LocationRef: Codable {
        let name: String
        let url: String
    }
}
