//
//  BaseResponseModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 02/10/2023.
//

import Foundation


struct APIResponse<T: Codable>: Codable {
    var statusCode: Int?
    var data: T?
    var status: String?
    var message: String?
    var error: String?
}

