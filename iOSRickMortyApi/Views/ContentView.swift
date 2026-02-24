//
//  ContentView.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 22/02/2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = RickAndMortyAPIViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {

                TabButtonView(viewModel: vm) { tab in
                    vm.tabButton = tab
                }
                SearchView(viewModel: vm).padding(.horizontal, 10)
                switch vm.loadState {
                case .idle:
                    EmptyView()
                case .loading:
                    LoadingView()
                case .success:
                    DataViews()
                case .error(let error):
                    CustomEmptyStateView(error: error)
                }

                Spacer()

            }
            .onChange(of: vm.tabButton) { _, _ in
                Task { await vm.search() }
            }
            .onAppear {
                Task { await vm.search() }
            }
        }.navigationTitle(
            Text("Rick and Morty API")
        )
    }

    @ViewBuilder func CustomEmptyStateView(error: Error? = nil) -> some View {
        VStack {
            Text(
                error != nil
                    ? "ERREUR: \(error!.localizedDescription)"
                    : "AUCUN(E)S \(vm.tabButton.rawValue.uppercased())"
            )
            .bold()
            Image(systemName: "multiply.circle.fill")
                .resizable()
                .foregroundStyle(Color(.red))
                .frame(width: 70, height: 70)
        }
    }

    @ViewBuilder func LoadingView() -> some View {
        VStack {
            ProgressView()
            Text("Chargement...")
        }
    }

    @ViewBuilder func DataViews() -> some View {
        VStack {
            switch vm.tabButton {
            case .character:

                if vm.characters.isEmpty {
                    Spacer()
                    CustomEmptyStateView()

                } else {
                    List(vm.characters) { character in
                        CharacterItem(character: character)
                    }
                    .id(vm.tabButton)
                    .padding(0)
                    .listStyle(.plain)
                }

            case .episode:
                if vm.episodes.isEmpty {
                    Spacer()
                    CustomEmptyStateView()
                } else {
                    List(vm.episodes) { episode in
                        Text(episode.name)
                    }
                    .id(vm.tabButton)
                    .listStyle(.plain)
                }
            case .location:
                if vm.locations.isEmpty {
                    Spacer()
                    CustomEmptyStateView()
                } else {
                    List(vm.locations) { location in
                        Text(location.name)
                    }
                    .id(vm.tabButton)
                    .listStyle(.plain)
                }
            }
            Spacer()
        }
    }

}

#Preview {
    ContentView()
}
