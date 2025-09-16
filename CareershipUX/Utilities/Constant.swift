//
//  Constant.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 14/10/2023.
//

import SwiftUI


struct Constant {
    
    var userID: Int {
        return getUser()?.id ?? -1
    }
    
    var user: User? {
        return self.getUser()
    }
    
    static let sharedInstance = Constant()
    static var fcmToken: String?
    
    private init() {
        
    }
    
    private func getUser() -> User? {
        @AppStorage("user_info") var appStorageUserInfo = Data()
        do {
            let model = try JSONDecoder().decode(User.self, from: appStorageUserInfo)
            return model
        } catch let err {
            print(err)
        }
        return nil
        
    }
    
}
