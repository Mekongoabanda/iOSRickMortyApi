//
//  TabButtonsView.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

import SwiftUI

struct TabButtonView: View {
    @StateObject var viewModel: RickAndMortyAPIViewModel
    var action: (TabButtonType) -> Void
    var body: some View {
        HStack(spacing: 12) {
            
            ForEach(TabButtonType.allCases){tab in
                Button {
                    
                    action(tab)
                } label: {
                    Text(tab.rawValue)
                        .padding(10)
                        .background(viewModel.tabButton == tab ? Color(.darkGray) : Color(.systemGray))
                        .foregroundStyle(Color(.white))
                        .bold()
                        .cornerRadius(10)
                }
            }
            
        }
    }
}

#Preview("TabButtonView") {
    
    TabButtonView(viewModel: RickAndMortyAPIViewModel()) { tab in
        
    }
}

