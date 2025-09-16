//
//  RecentlyJoinedViewModel.swift
//  CareershipUX
//
//  Created by Apple on 17/09/2022.
//


import Foundation
import Combine
import SwiftUI
extension RecentlyJoinedList
{
    
    @MainActor class recentViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = recentUserListModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false

      //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
      //  @AppStorage("auth_token") var appAuthToken = ""
      //  @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        
        @Published var isActiveForCatList = false
        
        
        func getPlaylistItem(parSearch:String)
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuthnSearch(endpoint: .allUsers,params: parSearch, type: recentUserListModel.self)
                .sink { completion in
                    self.showProgress = false
                    
                    switch completion {
                    case .failure(let err as ResponseError):
                        self.showAlert = true
                        self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    case .finished:
                        
                        
                        // self.showAlert = true
                        // self.alertTxt = "Finished with Success"
                        print("Finished")
                    case .failure(let eror):
                        self.showAlert = true
                        self.alertTxt = "Error:\(eror.localizedDescription)"
                        print("Error:\(eror.localizedDescription)")
                    }
                }
        receiveValue: { [weak self] modelValue in
            
            let valModel = modelValue as recentUserListModel
            guard let modelData = try? JSONEncoder().encode(valModel) else {return}
            
            
            self!.currentUser = valModel
            
            self!.hasData = true
            
            
        }
        .store(in: &cancellables)
        }
    }
}


struct recentUserListModel:Encodable,Decodable,Hashable{

    let status: String?
    let statusCode: Int?
    let message: String?
    var data: userlist?
    let error: JSONNull?

}


struct userlist:Encodable,Decodable,Hashable{

    var users:[userDetail]?

}

struct userDetail:Encodable,Decodable,Hashable{
    
    let id:Int?
    let full_name:String?
    let image:String?
                
}

