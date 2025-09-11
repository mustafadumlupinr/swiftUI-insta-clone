//
//  CurrentUserProfileView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
    private let gridItems : [GridItem] = [
        .init(.flexible(), spacing: 1),
        .init(.flexible(), spacing: 1),
        .init(.flexible(),spacing: 1)
    ]
    var body: some View {
        // NavigationStack {
                 VStack{
                     //İsim ve açıklama kısmı
                     HStack () {
                         NetworkImageView(imageUrl: "https://www.biyografiler.com/personpicture/cristianoronaldo.jpg")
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
                     
                     ScrollView {
                         LazyVGrid(columns: gridItems, spacing: 1){
                             ForEach(0...10,id: \.self){ index in
                                 NetworkImageView(imageUrl: "https://www.biyografiler.com/personpicture/cristianoronaldo.jpg")
                                 
                                 
                             }
                             
                         }
                     }
                     
                 }.navigationTitle("Profile").navigationBarTitleDisplayMode(.inline).toolbar{
                 ToolbarItem(placement: .topBarTrailing) {
                     Image(systemName: "line.3.horizontal")
                 }
             }
       //  }
    }
}

#Preview {
    CurrentUserProfileView()
}
