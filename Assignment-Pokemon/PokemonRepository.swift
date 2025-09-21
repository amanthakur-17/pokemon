//
//  PokemonRepository.swift
//  Assignment-Pokemon
//
//  Created by Aman on 21/09/25.
//


import Foundation
import SwiftUI

protocol PokemonRepository {
    func fetchPokemonList(completion: @escaping (Result<[Pokemon], Error>) -> Void)
    func fetchPokemonDetail(name: String, completion: @escaping (Result<PokemonDetailResponse, Error>) -> Void)
}

class PokemonAPI: PokemonRepository {
    private let baseUrl = "https://pokeapi.co/api/v2/"

    func fetchPokemonList(completion: @escaping (Result<[Pokemon], Error>) -> Void) {
        guard let url = URL(string: "\(baseUrl)pokemon?limit=100") else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode(PokemonListResponse.self, from: data)
                let pokemons = decoded.results.enumerated().map { (index, result) in
                    Pokemon(
                        name: result.name.capitalized,
                        imageUrl: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(index+1).png"
                    )
                }
                completion(.success(pokemons))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    func fetchPokemonDetail(name: String, completion: @escaping (Result<PokemonDetailResponse, Error>) -> Void) {
        guard let url = URL(string: "\(baseUrl)pokemon/\(name.lowercased())") else { return }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }

            do {
                let decoded = try JSONDecoder().decode(PokemonDetailResponse.self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
