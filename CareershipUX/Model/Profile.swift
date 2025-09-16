//
//  Profile.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 03/10/2023.
//

import Foundation


struct UserProfileResponse: Codable {
    var id: Int?
    var fullName: String?
    var email: String?
    var gender: String?
    var ethnicity: String?
    var currentlyDo: String?
    var about: String?
    var socialLinks: SocialLinks?
    var nationality: String?
    var userInterestTags: [ProfileUserInterestTag]?
    var interestTags: String?
    var otherQuestionAnswer: String?
    var image: String?
    var verificationStatus: String?
    var profileVerificationStatus: String?
    var isAdmin: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case email
        case gender
        case ethnicity = "identify_heritage_ethnicity"
        case currentlyDo = "currently_do"
        case about
        case socialLinks = "social_links"
        case nationality
        case userInterestTags
        case interestTags
        case otherQuestionAnswer = "other_question_answer"
        case image
        case verificationStatus = "verification_status"
        case profileVerificationStatus = "profile_verification_status"
        case isAdmin = "is_admin"
    }
}

struct SocialLinks: Codable {
    var instagram: String?
    var tiktok: String?
    var twitter: String?
    //var facebook: String?
    var linkedin: String?
}


struct ProfileUserInterestTag: Codable, Hashable, Identifiable {
    var id = UUID()
    var interestTag: InterestTag?
    enum CodingKeys: String, CodingKey {
        case interestTag = "interest_tag"
    }
}


struct ReportUser: Codable {
    var status: String?
    var id: Int?
    var report_on_user_id: Int?
    var description: String?
    var report_by_user_id: Int?
}
