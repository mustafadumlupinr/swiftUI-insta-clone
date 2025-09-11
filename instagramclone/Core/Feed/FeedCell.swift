//
//  FeedCell.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct FeedCell: View {
    let post:Post
    
    var body: some View {
        VStack{
            //Profil Fotoğrafı ve kullanıcı adı
            HStack{
                
                if let user = post.user{
                    NetworkImageView(imageUrl: user.profilePictureUrl ?? " " )
                        .frame(width: 40,height: 40)
                        .clipShape(Circle())
                    Text(user.username)
                        .font(.footnote)
                        .fontWeight(.bold)
                        .foregroundStyle(Color("customBlackColor"))
                }
                Spacer()
            }.padding(.leading,8)
            
            //Post Görseli
            NetworkImageView(imageUrl: post.imageUrl)
                .frame(height: 400)
                .clipShape(Rectangle())
            
            //Action Butonları
            HStack{
                Button{
                    
                }label: {
                    PostStatView(text: "\(post.likes)", image: "heart")
                }
                
                Button{
                    
                }label: {
                    PostStatView(text: "56.7K", image: "bubble.right")
                }
                
                Button{
                    
                }label: {
                    PostStatView(text: "1.5K", image: "paperplane")
                }
                
                Spacer()
            }.padding(.leading,8)
                .padding(.top,4)
                .foregroundStyle(Color("customBlackColor"))
            
                HStack{
                    Text(post.user?.username ?? "").fontWeight(.semibold)
                    +
                    Text(post.caption)
                }.frame(maxWidth: .infinity, alignment: .leading)
                .font(.footnote)
                .padding(.leading,10)
            //Şuanki zamanı gösteriyor düzeltme gelecek
            Text("\(post.timestamp.formatted(.dateTime.hour(.twoDigits(amPM: .abbreviated)))) ago")
                .font(.footnote)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading,10)
                .padding(.top,1)
                .foregroundStyle(.gray)
            //Açıklama kısmı
        }
    }
}

#Preview {
    FeedCell(post: Post.MOCK_POSTS[0])
}

struct PostStatView: View {
    let text: String
    let imageText: String
    
    init(text: String, image: String) {
        self.text = text
        self.imageText = image
    }
    
    var body: some View {
        HStack {
            Image(systemName: imageText)
                .imageScale(.large)
            Text(text)
                .font(.footnote)
                .fontWeight(.semibold)
        }
    }
}
