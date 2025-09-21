//
//  HomeViewModel.swift
//  Assignment-Pokemon
//
//  Created by Aman on 21/09/25.
//


import Foundation

class HomeViewModel: ObservableObject {
    @Published var pokemons: [Pokemon] = []
    @Published var searchText: String = ""
    
    private var allPokemons: [Pokemon] = []
    private let repository: PokemonRepository

    init(repository: PokemonRepository = PokemonAPI()) {
        self.repository = repository
        fetchPokemons()
    }

    func fetchPokemons() {
        repository.fetchPokemonList { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let pokemons):
                    self?.allPokemons = pokemons
                    self?.pokemons = pokemons
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
    
    func search() {
            if searchText.isEmpty {
                pokemons = allPokemons
            } else {
                pokemons = allPokemons.filter { $0.name.lowercased().contains(searchText.lowercased()) }
            }
        }
}

class DetailViewModel: ObservableObject {
    @Published var detail: PokemonDetailResponse?
    private let repository: PokemonRepository

    init(repository: PokemonRepository = PokemonAPI()) {
        self.repository = repository
    }

    func fetchDetail(name: String) {
        repository.fetchPokemonDetail(name: name) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let detail):
                    self?.detail = detail
                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}
