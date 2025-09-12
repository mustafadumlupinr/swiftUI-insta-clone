//
//  CurrentUserProfileView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
   let user: User
    
    var posts: [Post] {
        return Post.MOCK_POSTS.filter({$0.user?.username == user.username})
    }
    var body: some View {
        // NavigationStack {
                 VStack{
                     //İsim ve açıklama kısmı
                     HStack () {
                         NetworkImageView(imageUrl:user.profilePictureUrl ?? "")
                             .frame(width: 80, height: 80)
                             .padding(10)
                             .clipShape(Circle())
                             .overlay(Circle().stroke(.gray, lineWidth: 3))
                         
                         VStack(alignment: .leading){
                             Text("Mustafa Dumlupınar")
                                 .font(.headline)
                             HStack(spacing:35){
                                 UserStatView(upperText: 0, lowerText: "posts")
                                 UserStatView(upperText: 0, lowerText: "follower")
                                 UserStatView(upperText: 0, lowerText: "follow")
                             }
                         }.padding(.horizontal,8)
                         
                     }
                     
                     Button(action: {},
                            label:{
                         Text("Edit Profile")
                             .font(.subheadline)
                             .fontWeight(.bold)
                             .frame(width: 360,height: 32)
                             .foregroundStyle(Color("buttonTextColor"))
                             .overlay(RoundedRectangle(cornerRadius: 8).stroke(.gray, lineWidth: 1))
                     })
                     
                     Divider().background(Color("customBlackColor"))
                     
                     PostGridView(posts: posts)
                     
                 }.navigationTitle("Profile").navigationBarTitleDisplayMode(.inline).toolbar{
                 ToolbarItem(placement: .topBarTrailing) {
                     Image(systemName: "line.3.horizontal")
                 }
             }
       //  }
    }
}

#Preview {
    CurrentUserProfileView(user: User.MOCK_USER[0])
}
