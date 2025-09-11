//
//  ProfileView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct ProfileView: View {
    private let gridItems : [GridItem] = [
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1),
        .init(.flexible(),spacing: 1)
    ]
    
    let user: User
    
        init(user: User) {
        self.user = user
    }
    
    var body: some View {
       // NavigationStack {
        VStack(){
                    //İsim ve açıklama kısmı
                    HStack{
                        NetworkImageView(imageUrl: user.profilePictureUrl ?? "")
                            .frame(width: 80, height: 80)
                            .padding(10)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(.gray, lineWidth: 3))
                            .padding(.leading,16)
                        
                        VStack(alignment: .leading){
                            Text(user.fullName ?? "")
                                .font(.headline)
                            HStack(spacing:35){
                                UserStatView(upperText: 0, lowerText: "posts")
                                UserStatView(upperText: 0, lowerText: "follower")
                                UserStatView(upperText: 0, lowerText: "follow")
                            }
                        }.padding(.horizontal,8)
                        
                        Spacer()
                        
                    }
                    
                    Button{
                        
                    } label:{
                        Text("Edit Profile")
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .frame(width: 360,height: 32)
                            .foregroundStyle(Color("buttonTextColor"))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(.gray, lineWidth: 1))
                    }
                    
                    Divider().background(Color("customBlackColor"))
                    
                    ScrollView {
                        LazyVGrid(columns: gridItems, spacing: 1){
                            ForEach(0...10,id: \.self){ index in
                                NetworkImageView(imageUrl: "https://www.biyografiler.com/personpicture/cristianoronaldo.jpg")
                                
                                
                            }
                            
                        }
                    }
                    
                }
                .navigationTitle("Profile")
                .navigationBarTitleDisplayMode(.inline)
                
      //  }
    }
}


#Preview {
    ProfileView(user: User.MOCK_USER[0])
}
