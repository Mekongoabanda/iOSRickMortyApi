//
//  TabButtonType.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

enum TabButtonType: String, Identifiable, CaseIterable {
    case character = "Characters"
    case episode = "Episodes"
    case location = "Locations"
    
    var id: String { rawValue }
}
