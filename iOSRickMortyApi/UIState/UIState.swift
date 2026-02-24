//
//  UIState.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//
import Foundation

enum LoadState {
    case idle
    case loading
    case success
    case error(Error)
}
