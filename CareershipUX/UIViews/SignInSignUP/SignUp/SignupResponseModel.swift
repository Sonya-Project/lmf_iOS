//
//  SignupResponseModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/09/2023.
//

import Foundation


// MARK: - HomeList
struct SignUpData: Codable {
    
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: SignUpModel?
    let error: JSONNull?
    
}

// MARK: - DataClass
struct SignUpModel: Codable {
    
    let user: User?
    let authentication: String?
    
}
