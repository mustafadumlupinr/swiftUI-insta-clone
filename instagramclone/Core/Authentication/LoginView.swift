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
            Spacer()
            NetworkImageView(imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYsW-Rf649MT5w_uEMRdR55QHY0BM4xJLsjt4wzH8WVzDDO6sehZ507jq2444yqP4fgQ&usqp=CAU")
                .frame(width: 100, height: 60)
            
            VStack(spacing: 8){
                TextField("Enter Your email", text: $email)
                    .autocapitalization(.none)
                    .modifier(IGTextFieldModifier())
                SecureFieldWithButton("Enter Your password", text: $password)
                    .autocapitalization(.none)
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
                .padding(.top,12)
            
            Spacer()
            Divider()
            NavigationLink{
                RegisterView()
                    .navigationBarBackButtonHidden(true)
            }label: {
                HStack{
                    Text("Don't have an account?")
                    Text("Sign Up")
                        .fontWeight(.bold)
                    
                }
            }

        }
    }
}

#Preview {
    LoginView()
}
