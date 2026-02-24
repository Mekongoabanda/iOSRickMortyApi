//
//  ListItem.swift
//  iOSRickMortyApi
//
//  Created by Yannick Edouard MEKONGO ABANDA on 23/02/2026.
//

import SwiftUI

struct CharacterItem: View {
    @State var character: Character
    
    var body: some View {
        HStack(spacing: 12) {
            RemoteAsyncImage(
                url: URL(string: character.image),
                maxWidth: 150,
                loadingText: "Image loading..."
            )
            VStack(alignment: .leading, spacing: 4) {
                Text(character.name)
                    .font(.title3)
                    .bold()
                    .foregroundStyle(Color(.white))
                HStack {
                    Circle()
                        .fill(character.status.contains("Dead") ? Color.red : Color.green)
                        .frame(width: 8, height: 8)
                    Text("\(character.status) • \(character.species)")
                        .font(.subheadline)
                        .foregroundStyle(Color(.white))
                }
                Text("Last Known location:")
                    .font(.system(size: 12, weight: .regular))
                    .padding(.top, 6)
                    .foregroundStyle(Color(.white).opacity(0.6))
                HStack {
                    if !character.location.url.isEmpty {
                        RemoteAsyncImage(
                            url: URL(string: character.location.url),
                            maxWidth: 40,
                            loadingText: ""
                        )
                    }
                    Text("\(character.location.name)")
                        .font(.subheadline)
                        .foregroundStyle(Color(.white))
                }
                Text("First Seen In:")
                    .font(.system(size: 12, weight: .regular))
                    .padding(.top, 6)
                    .foregroundStyle(Color(.white).opacity(0.6))
                HStack {
                    if !character.origin.url.isEmpty {
                        RemoteAsyncImage(
                            url: URL(string: character.origin.url),
                            maxWidth: 40,
                            loadingText: ""
                        )
                    }
                    Text("\(character.origin.name)")
                        .font(.subheadline)
                        .foregroundStyle(Color(.white))
                }
                Spacer()
            }.padding(EdgeInsets(top: 10, leading: 8, bottom: 0, trailing: 0))
            Spacer()
        }.frame(maxWidth: .infinity, maxHeight: 200)
            .background(Color(.darkGray).opacity(0.78))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview("CharacterItem") {
    var character = Character(
        id: 1,
        name : "Donna Gueterman",
        status : "Dead",
        species : "Robot",
        type : "",
        gender : "Female",
        image : "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        episode : ["https://rickandmortyapi.com/api/episode/1"],
        location : Character.LocationRef(name: "Planet Squanch", url: "https://upload.wikimedia.org/wikipedia/commons/c/c7/Saturn_during_Equinox.jpg"),
        origin : Character.LocationRef(name: "Mars", url: "https://static.scientificamerican.com/sciam/cache/file/C454F5A6-536E-4C9F-AA6AF354BB85A85B_source.jpg?w=1200"),
        url : "",
        created : ""
    )
    
    CharacterItem(character: character)
}

