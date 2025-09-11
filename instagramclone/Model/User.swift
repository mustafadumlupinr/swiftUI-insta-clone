//
//  User.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 11.09.2025.
//

import Foundation


struct User : Identifiable ,Hashable, Codable {
    let id : String
    var username : String
    let email : String
    var fullName : String?
    var profilePictureUrl : String?
    var bio : String?
    

}


extension User {
    
    static var MOCK_USER: [User] = [
        .init(id: UUID().uuidString, username: "L.Messi", email: "demo@demo.com", fullName: "Messi", profilePictureUrl: "https://img.a.transfermarkt.technology/portrait/big/28003-1740766555.jpg?lm=1", bio: ""),
        .init(id: UUID().uuidString, username: "C.Ronaldo", email: "demo1@demo.com", fullName: "Ronaldo", profilePictureUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT5MKy83ppynHEKCSQ0T8WQqANLwUiWBvm6ZQ&s", bio: ""),
        .init(id: UUID().uuidString, username: "K.Benzema", email: "demo2@demo.com", fullName: "Benzema", profilePictureUrl: "https://img.a.transfermarkt.technology/portrait/big/18922-1702414196.jpg?lm=1", bio: ""),
        .init(id: UUID().uuidString, username: "A.Güler", email: "demo3@demo.com", fullName: "Arda güler", profilePictureUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhQMrYGikosEK7ljx6usfXAk38kavVU4xYAA&s", bio: "")
    ]
}
