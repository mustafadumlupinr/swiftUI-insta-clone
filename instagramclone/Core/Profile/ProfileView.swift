//
//  ProfileView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct ProfileView: View {
   
    
    let user: User
    
    var posts: [Post] {
        return Post.MOCK_POSTS.filter({$0.user?.username == user.username})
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
            
                PostGridView(posts: posts)
                    
                    
                    
                }
                .navigationTitle("Profile")
                .navigationBarTitleDisplayMode(.inline)
                
      //  }
    }
}


#Preview {
    ProfileView(user: User.MOCK_USER[0])
}
