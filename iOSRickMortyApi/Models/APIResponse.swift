//
//  APIResponse.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

struct APIResponse<T: Decodable>: Decodable {
    let info: APIInfo?
    let results: [T]
}
