//
//  PokemonListResponse.swift
//  Assignment-Pokemon
//
//  Created by Aman on 21/09/25.
//
import SwiftUI

struct PokemonListResponse: Codable {
    let results: [PokemonResult]
}

struct PokemonResult: Codable {
    let name: String
    let url: String
}

struct PokemonDetailResponse: Codable {
    let name: String
    let sprites: Sprites
    let stats: [Stat]

    struct Sprites: Codable {
        let front_default: String?
    }

    struct Stat: Codable {
        let base_stat: Int
        let stat: StatInfo

        struct StatInfo: Codable {
            let name: String
        }
    }
}

struct Pokemon: Identifiable {
    let id = UUID()
    let name: String
    let imageUrl: String
}
