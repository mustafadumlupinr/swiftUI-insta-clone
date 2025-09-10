//
//  NetworkImageView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct NetworkImageView: View {
    let imageUrl: String
    
    init(imageUrl: String) {
        self.imageUrl = imageUrl
    }
    
    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFill()
            } else if phase.error != nil {
                Color.red // hata durumunda
            } else {
                ProgressView() // yüklenirken
            }
        }
           }
}


