//
//  SecureFieldWithButton.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct SecureFieldWithButton: View {
    @Binding private var text: String
    @State private var isSecured: Bool = true
    private var title: String
    
    init(_ title : String,text: Binding<String>) {
        self.title = title
        self._text = text
        
    }
    
    var body: some View {
        ZStack(alignment:.trailing){
            Group{
                if isSecured {
                    SecureField(title,text: $text)
                        .modifier(IGTextFieldModifier())
                }else{
                    TextField(title,text: $text)
                        .modifier(IGTextFieldModifier())
                }
            }
            Button{
                isSecured.toggle()
            } label: {
                Image(systemName: isSecured ? "eye.slash" : "eye")
                    .tint(.gray)
            }.padding(.trailing,36)
        }
    }
}

#Preview {
    SecureFieldWithButton("password", text: .constant(""))
}
