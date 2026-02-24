//
//  SearchView.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

import SwiftUI

struct SearchView: View {
    @StateObject var viewModel: RickAndMortyAPIViewModel
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Color(.darkGray))
            
            TextField("Search \(viewModel.tabButton.rawValue) by name",
                      text: $viewModel.searchText
            ).padding(.leading, 8)
                .onSubmit {
                    Task {
                        await viewModel.search()
                    }
                }
            Spacer()
            Image(systemName: "paperplane.fill")
                .foregroundStyle(Color(.darkGray))
                .onTapGesture {
                    Task { await viewModel.search() }
                }
        }.padding(18)
            .cornerRadius(18)
            .border(Color(.systemGray5), width: 2)
            
    }
}

#Preview {
    SearchView(viewModel: RickAndMortyAPIViewModel())
}
