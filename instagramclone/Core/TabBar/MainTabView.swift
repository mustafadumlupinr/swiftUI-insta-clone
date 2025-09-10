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
            Text("Search")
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
            ProfileView()
                .tabItem {
                    Image(systemName: "person")
                }
            
            
        }
    }
}


#Preview {
    MainTabView()
}
