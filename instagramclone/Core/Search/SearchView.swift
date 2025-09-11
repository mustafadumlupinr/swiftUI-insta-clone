//
//  SearchView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import SwiftUI

struct SearchView: View {
    @State var searchText: String = ""
    var body: some View {
        NavigationStack {
            ScrollView{
                LazyVStack{
                    ForEach(User.MOCK_USER){ user in
                        NavigationLink(value:user) {
                            HStack{
                                NetworkImageView(imageUrl: user.profilePictureUrl ?? "")
                                    .frame(width: 40,height: 40)
                                    .clipShape(Circle())
                                VStack(alignment: .leading){
                                    if let fullName = user.fullName{
                                        Text(fullName)
                                            .fontWeight(.bold)
                                    }
                                    Text("@\(user.username)")
                                        .font(.caption)
                                }
                                Spacer()
                            }
                        }.foregroundStyle(Color("customBlackColor"))
                    }
                }.padding(.horizontal,12)
                .searchable(text: $searchText,prompt: "Search...")
            }
            .navigationDestination(for:User.self, destination: { user in
                ProfileView(user: user)
            })
            .navigationTitle("Explore")
            .navigationBarTitleDisplayMode(.inline)
        }.tint(Color("customBlackColor"))
    }
}

#Preview {
    SearchView()
}
