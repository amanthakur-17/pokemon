//
//  HomeView.swift
//  Assignment-Pokemon
//
//  Created by Aman on 21/09/25.
//


import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationView {
            VStack{
                TextField("Search Pokémon...", text: $viewModel.searchText)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding([.horizontal, .top])
                    .onChange(of: viewModel.searchText) {
                        viewModel.search()
                    }
//                    .onChange(of: viewModel.searchText) { _ in
//                        viewModel.search()
//                    }
                List(viewModel.pokemons) { pokemon in
                    NavigationLink(destination: DetailView(pokemonName: pokemon.name)) {
                        HStack {
                            AsyncImage(url: URL(string: pokemon.imageUrl)) { image in
                                image.resizable().scaledToFit()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 50)
                            
                            Text(pokemon.name)
                                .font(.headline)
                        }
                    }
                }
                .listStyle(PlainListStyle())
            }
            .navigationTitle("Pokédex")
        }
    }
}
