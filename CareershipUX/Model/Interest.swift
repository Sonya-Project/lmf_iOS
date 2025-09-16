//
//  Interest.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 03/10/2023.
//

import Foundation


struct InterestTag: Codable,Identifiable, Hashable {
    var id: Int?
    var name: String?
    var image: String?
    var status: String?
    var adminId: Int?
    var isSelected: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id,name,image,status
        case adminId = "admin_id"
    }
}
