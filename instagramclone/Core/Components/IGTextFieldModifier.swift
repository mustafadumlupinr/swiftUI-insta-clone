//
//  IGTextFieldModifier.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct IGTextFieldModifier: ViewModifier {
    func body(content : Content) -> some View {
        content
            .font(.subheadline)
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal,24)
    }
}

