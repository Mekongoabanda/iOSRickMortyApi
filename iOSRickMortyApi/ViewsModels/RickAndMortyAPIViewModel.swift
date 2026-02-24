//
//  RickANdMortyAPI.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

import Combine
import Foundation
import SwiftUI

class RickAndMortyAPIViewModel: ObservableObject {
    @Published var loadState: LoadState = .idle
    @Published var tabButton: TabButtonType = .character
    @Published var searchText: String = ""
    @Published var characters: [Character] = []
    @Published var episodes: [Episode] = []
    @Published var locations: [Location] = []

    private let characterService: CharacterServiceProtocol
    private let locationService: LocationServiceProtocol
    private let episodeService: EpisodeServiceProtocol

    init(
        characterService: CharacterServiceProtocol = CharacterService(),
        locationService: LocationServiceProtocol = LocationService(),
        episodeService: EpisodeServiceProtocol = EpisodeService()
    ) {
        self.characterService = characterService
        self.locationService = locationService
        self.episodeService = episodeService
    }

    func search() async {
        loadState = .loading
        do {
            switch tabButton {
            case .character:
                let res = try await characterService.search(name: searchText, page: nil)
                characters = res.results
                locations = []
                episodes = []
            case .location:
                let res = try await locationService.search(name: searchText, page: nil)
                locations = res.results
                episodes = []
                characters = []
            case .episode:
                let res = try await episodeService.search(name: searchText, page: nil)
                episodes = res.results
                characters = []
                locations = []
            }
            loadState = .success
        } catch {
            characters = []
            locations = []
            episodes = []
            loadState = .error(error)
        }
    }

}
