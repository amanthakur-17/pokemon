//
//  DetailView.swift
//  Assignment-Pokemon
//
//  Created by Aman on 21/09/25.
//


import SwiftUI

struct DetailView: View {
    let pokemonName: String
    @StateObject private var viewModel = DetailViewModel()

    var body: some View {
        VStack(spacing: 16) {
            if let detail = viewModel.detail {
                if let imageUrl = detail.sprites.front_default {
                    AsyncImage(url: URL(string: imageUrl)) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 150, height: 150)
                }

                Text(detail.name.capitalized)
                    .font(.largeTitle)
                    .fontWeight(.bold)

                VStack(alignment: .leading) {
                    Text("Stats")
                        .font(.title2)
                        .padding(.bottom, 4)

                    ForEach(detail.stats, id: \.stat.name) { stat in
                        Text("\(stat.stat.name.capitalized): \(stat.base_stat)")
                    }
                }
                Spacer()
            } else {
                ProgressView().onAppear {
                    viewModel.fetchDetail(name: pokemonName)
                }
            }
        }
        .padding()
        .navigationTitle(pokemonName)
    }
}
