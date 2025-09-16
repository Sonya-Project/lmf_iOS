//
//  UserModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/09/2023.
//

import Foundation


struct UserResponse:Encodable, Decodable, Hashable  {
    var status : String?
    var statusCode : Int?
    var message : String?
    var data : DataModelUser?
    var error: String?
}

struct UUser:Encodable, Decodable, Hashable  {
    
    var status : String?
    var statusCode : Int?
    var message : String?
    var data : DataModelUser?
    var error: String?

}


struct DataModelUser:Encodable, Decodable, Hashable {
    
    var user : User?
    var authentication: String?
    var interestTagSelected:[interestTagSelected]?
}


struct User:Encodable, Decodable, Identifiable, Hashable {
    
    var id: Int?
    var full_name: String?
    var email: String?
    var role: String?
    var status: String?
    var created_at: String?
    var updated_at: String?
    var phone: String?
    var gender: String?
    var identify_heritage_ethnicity: String?
    var currently_do: String?
    var country_of_joining: String?
    var industry_experience: String?
    var thing_you_support: String?
    var nationality: String?
    var image: String?
    var password_reset_code: String?
    var verification_status: String?
    var subscriptionStatus: Bool?
    
}

