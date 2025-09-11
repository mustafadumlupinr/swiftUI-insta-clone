//
//  MainTabView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 8.09.2025.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView{
            
            FeedView()
                .tabItem {
                    Image(systemName: "house")
                }
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
            Text("Upload")
                .tabItem {
                    Image(systemName: "plus.app.fill")
                }
            Text("Notifications")
                .tabItem {
                    Image(systemName: "heart")
                }
            CurrentUserProfileView()
                .tabItem {
                    Image(systemName: "person")
                }
            
            
        }
    }
}


#Preview {
    MainTabView()
}
