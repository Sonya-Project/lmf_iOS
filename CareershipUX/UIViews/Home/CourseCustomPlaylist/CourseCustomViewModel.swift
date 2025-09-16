//
//  CourseCustomViewModel.swift
//  CareershipUX
//
//  Created by Apple on 17/09/2022.
//

import Foundation
import Combine
import SwiftUI
extension CourseCustomPlist
{
    
    @MainActor class crCustomViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = coursesListModelPlst.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false

      //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
      //  @AppStorage("auth_token") var appAuthToken = ""
      //  @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        
        @Published var isActiveForCatList = false
        
        
        func getPlaylistItem(parSearch:String,plstID:String)
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuthnSearchNId(endpoint: .allCustomPl, pListID: "&custom_playlist_id=\(plstID)",params: parSearch, type: coursesListModelPlst.self)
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
            
            let valModel = modelValue as coursesListModelPlst
            guard let modelData = try? JSONEncoder().encode(valModel) else {return}
            
            
            self!.currentUser = valModel
            
            self!.hasData = true
            
            
        }
        .store(in: &cancellables)
        }
    }
}

//
//struct coursesListModel:Encodable,Decodable,Hashable{
//
//    let status: String?
//    let statusCode: Int?
//    let message: String?
//    var data: InterestBaseCourseList?
//    let error: JSONNull?
//
//}
//
//
//struct InterestBaseCourseList:Encodable,Decodable,Hashable{
//
//    var interestBaseCourseList:[CourseObj]?
//
//}

struct coursesListModelPlst:Encodable,Decodable,Hashable{
    
    let status: String?
    let statusCode: Int?
    let message: String?
    var data: CustomPlaylistDeta?
    let error: JSONNull?
    
}

struct CustomPlaylistDeta:Encodable,Decodable,Hashable{
    
    let customPlaylist: [CustomPlaylistModelT]?
   
    
}

struct CustomPlaylistModelT: Encodable,Decodable,Hashable {
    let id: Int?
    let name, status: String?
    let adminID: Int?
    let createdAt, updatedAt: String?
    let courses: [CourseTT]?

    enum CodingKeys: String, CodingKey {
        case id, name, status
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case courses
    }
}

// MARK: - Course
struct CourseTT: Encodable,Decodable,Hashable {
    let id: Int
    let name, image, status, rating: String
    let adminID: Int
    let createdAt, updatedAt: String
   // let customCoursePlaylists: CustomCoursePlaylists

    enum CodingKeys: String, CodingKey {
        case id, name, image, status, rating
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
      //  case customCoursePlaylists = "custom_course_playlists"
    }
}
