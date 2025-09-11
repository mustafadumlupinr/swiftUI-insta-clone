//
//  FeedCell.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 10.09.2025.
//

import SwiftUI

struct FeedCell: View {
    var body: some View {
        VStack{
            //Profil Fotoğrafı ve kullanıcı adı
            HStack{
                NetworkImageView(imageUrl: "https://encrypted-tbn0.gstatic.com/licensed-image?q=tbn:ANd9GcQefTHpWUTaIL4OKo5Q_axdrU-7GKVk2-dZQa_igpUiPI54F0YsWmRaT3MpCbaOJCdPh7l8La0tQ-xJ73C_kfhNmI39WkjOjwLgdgkHKyWS4Q")
                    .frame(width: 40,height: 40)
                    .clipShape(Circle())
                Text("Cristian Bale")
                    .font(.footnote)
                    .fontWeight(.bold)
                    .foregroundStyle(Color("customBlackColor"))
                Spacer()
            }.padding(.leading,8)
            
            //Post Görseli
            NetworkImageView(imageUrl: "https://encrypted-tbn2.gstatic.com/images?q=tbn:ANd9GcTtSUvY9UayIU0IoicKekxCJam-uXWUHB91AfN7EncIhn_YAZZ-7AEyJljuzp90Ck9P-b7FE9U")
                .frame(height: 400)
                .clipShape(Rectangle())
            
            //Action Butonları
            HStack{
                Button{
                    
                }label: {
                    PostStatView(text: "300K", image: "heart")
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
                Text("Cristian Bale").fontWeight(.semibold)
                +
                Text("The Dark Knight is now available on Apple TV")
            }.frame(maxWidth: .infinity, alignment: .leading)
            .font(.footnote)
            .padding(.leading,10)
            
            Text("10h ago")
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
    FeedCell()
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
