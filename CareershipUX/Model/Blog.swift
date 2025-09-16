//
//  Blog.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import Foundation

struct Blog: Codable,Identifiable, Hashable {
    var id: Int?
    var title: String?
    var description: String?
    var image: String?
    var updated_at: String?
    var created_at: String?
    var upvoted: Int?
    var downvoted: Int?
    var status: String?
    var blogVoting: [BlogVoting]?
    var blogFavouriteUsers: [BlogFavouriteUser]?
}


struct BlogVoting: Codable,Identifiable,Hashable {
    var id: Int?
    var user_id: Int?
    var type: String?
    var blog_id: Int?
    var created_at: String?
    var updated_at: String?
    var votedUsers: BlogVotedUser?
}

struct BlogVotedUser: Codable,Identifiable,Hashable {
    var id: Int?
    var full_name: String?
    var email: String?
    var image: String?
    var gender: String?
    var currently_do: String?
}
struct BlogFavouriteUser: Codable,Identifiable,Hashable {
    var id: Int?
    var user_id: Int?
    var blog_id: Int?
}
