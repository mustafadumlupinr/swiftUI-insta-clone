//
//  LoginView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        NavigationStack{
            NetworkImageView(imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsW-Rf649MT5w_uEMRdR55QHY0BM4xJLsjt4wzH8WVzDDO6sehZ507jq2444yqP4fgQ&usqp=CAU")
                .frame(width: 100, height: 60)
            
            VStack{
                TextField("Enter Your email", text: $email)
                    .autocapitalization(.none)
                    .font(.subheadline)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal,24)
                SecureField("Enter Your password", text: $password)
                    .autocapitalization(.none)
                    .font(.subheadline)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .padding(.horizontal,24)
            }
            
            Button{
                
            }label: {
                Text("Login")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("customBlackColor"))
                    .padding()
                
                }.frame(maxWidth: .infinity,alignment: .center)
                .overlay {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(.gray,lineWidth: 2)
                }
                .padding(.horizontal,24)

        }
    }
}

#Preview {
    LoginView()
}
