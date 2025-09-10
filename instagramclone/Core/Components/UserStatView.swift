//
//  UserStatView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct UserStatView: View {
    let upperText: Int
    let lowerText: String
    
    init(upperText: Int, lowerText: String) {
           self.upperText = upperText
           self.lowerText = lowerText
       }
    var body: some View {
        VStack(alignment: .leading){
            Text("\(upperText)")
                .font(.subheadline)
            Text(lowerText)
                .font(.caption)
        }
    }
}
