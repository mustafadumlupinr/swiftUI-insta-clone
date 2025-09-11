//
//  Post.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import Foundation

struct Post: Identifiable, Hashable, Codable {
    let id: String
    let ownerUid: String
    let caption: String
    var likes: Int
    let imageUrl: String
    let timestamp: Date
    var user: User?
}


extension Post {
    static var MOCK_POSTS: [Post] = [
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "caption 2", likes: 10, imageUrl: "https://assets.goal.com/images/v3/blta9a654dabc1ee377/25b217c35b6316011ec661f726d97e97bf069a8d.jpg?auto=webp&format=pjpg&width=3840&quality=60", timestamp: Date(), user: User.MOCK_USER[1]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "caption 1", likes: 10, imageUrl: "https://assets.goal.com/images/v3/blta9a654dabc1ee377/25b217c35b6316011ec661f726d97e97bf069a8d.jpg?auto=webp&format=pjpg&width=3840&quality=60", timestamp: Date(), user: User.MOCK_USER[0]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "caption 2", likes: 10, imageUrl: "https://assets.goal.com/images/v3/blta9a654dabc1ee377/25b217c35b6316011ec661f726d97e97bf069a8d.jpg?auto=webp&format=pjpg&width=3840&quality=60", timestamp: Date(), user: User.MOCK_USER[2]),
        .init(id: UUID().uuidString, ownerUid: UUID().uuidString, caption: "caption 3", likes: 10, imageUrl: "https://assets.goal.com/images/v3/blta9a654dabc1ee377/25b217c35b6316011ec661f726d97e97bf069a8d.jpg?auto=webp&format=pjpg&width=3840&quality=60", timestamp: Date(), user: User.MOCK_USER[3]),
    ]
        
    
}
