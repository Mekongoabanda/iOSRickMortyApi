//
//  RickANdMortyAPI.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

import Foundation
import SwiftUI
import Combine

class RickAndMortyAPIViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var episode: [Episode] = []
    @Published var location: [Location] = []
    
    init() {
        
    }
    
}
