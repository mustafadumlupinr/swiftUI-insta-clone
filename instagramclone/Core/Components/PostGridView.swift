//
//  PostGridView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 12.09.2025.
//

import SwiftUI



struct PostGridView: View {
    var posts: [Post]
    private let imageDimension: CGFloat = (UIScreen.main.bounds.width / 3) - 1
    private let gridItems : [GridItem] = [
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1),
        .init(.flexible(),spacing: 1)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: gridItems, spacing: 1){
                ForEach(posts){ post in
                    NetworkImageView(imageUrl: post.imageUrl)
                        .frame(width: imageDimension, height: imageDimension)
                        .clipped()
                    
                    
                }
                
            }
        }
    }
}

#Preview {
    PostGridView(posts: Post.MOCK_POSTS)
}
