//
//  Comment.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import Foundation


struct Comment: Codable,Identifiable, Hashable {
    var id: Int?
    var upvoted: Int?
    var blogId: Int?
    var comment: String?
    var userId: Int?
    var createdAt: String?
    var commentedUsers: CommentUserModel?
    var blogCommentsVoting: [BlogCommentVoting]?
    enum CodingKeys: String, CodingKey {
        case id
        case upvoted
        case blogId = "blog_id"
        case comment
        case userId = "user_id"
        case createdAt = "created_at"
        case commentedUsers
        case blogCommentsVoting
    }
    
}

struct CommentUserModel: Codable,Identifiable, Hashable {
    var id: Int?
    var image: String?
    var fullName: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case image
        case fullName = "full_name"
    }
}

struct BlogCommentVoting: Codable,Identifiable, Hashable {
    var id: Int?
    var type: String?
    var blogCommentId: Int?
    var userId: Int?
    var votedCommentsUsers: CommentUserModel?
    
    enum CodingKeys: String, CodingKey {
        case id
        case type
        case blogCommentId = "blog_comment_id"
        case userId = "user_id"
        case votedCommentsUsers
    }
}
