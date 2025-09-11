//
//  FeedView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct FeedView: View {
    var body: some View {
        NavigationStack {
            ScrollView{
                LazyVStack{
                    ForEach(Post.MOCK_POSTS){post in
                        FeedCell(post: post)
                        
                    }
                }.padding(.top,8)
            }
            .navigationTitle("Feed")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .topBarLeading) {
                    NetworkImageView(imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsW-Rf649MT5w_uEMRdR55QHY0BM4xJLsjt4wzH8WVzDDO6sehZ507jq2444yqP4fgQ&usqp=CAU")
                        .frame(width: 100, height: 32)
                }
            }
        }
    }
}

#Preview {
    FeedView()
}
