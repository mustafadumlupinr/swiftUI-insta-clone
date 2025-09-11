//
//  SearchView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct SearchView: View {
    @State var searchText: String = ""
    
    var body: some View {
        NavigationStack {
            ScrollView{
                LazyVStack{
                    ForEach(0...20, id: \.self){ user in
                        HStack{
                            NetworkImageView(imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaBC7ZUw1LiZ-OjaOznQcPggMp7u-CGr2ILA&s")
                                .frame(width: 40,height: 40)
                                .clipShape(Circle())
                            VStack(alignment: .leading){
                                Text("Scarlett Johansson")
                                    .fontWeight(.bold)
                                Text("@scarlettjohansson")
                                    .font(.caption)
                            }
                        }
                    }
                }
                .searchable(text: $searchText,prompt: "Search...")
            }.navigationTitle("Explore")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    SearchView()
}
