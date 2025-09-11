//
//  AddEmailView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct RegisterView: View {
    @State var email: String = ""
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack {
            VStack{
                Spacer()
                Text("Register our App")
                    .font(.title)
                    .fontWeight(.bold)
                Text("This section will be collect your userda")
                    .font(.footnote)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal,24)
                TextField("Enter Full Name...",text: $email)
                    .autocorrectionDisabled()
                    .modifier(IGTextFieldModifier())
                TextField("Enter Email...",text: $email)
                    .autocorrectionDisabled()
                    .modifier(IGTextFieldModifier())
                TextField("Enter Password...",text: $email)
                    .autocorrectionDisabled()
                    .modifier(IGTextFieldModifier())
                TextField("Enter Password Again...",text: $email)
                    .autocorrectionDisabled()
                    .modifier(IGTextFieldModifier())
                
                Button{
                    
                }label: {
                    Text("Register")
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
                
                Spacer()
            }.toolbar{
                ToolbarItem (placement: .topBarLeading){
                    Image(systemName: "chevron.left")
                        .onTapGesture {
                            dismiss()
                        }
                }
            }
        }
    }
}


