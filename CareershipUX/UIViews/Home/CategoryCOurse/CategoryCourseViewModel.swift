//
//  CategoryCourseViewModel.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import Foundation
import Combine
import SwiftUI
extension CategoryCOurseList
{
    
    @MainActor class crListViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = CatCoursesModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false

      //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
      //  @AppStorage("auth_token") var appAuthToken = ""
      //  @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        
        @Published var isActiveForCatList = false
        
    
        func getCatCourses(parSearch:String,plstID:String)
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuthnSearchNId(endpoint: .getCatCourses, pListID: "&category_id=\(plstID)",params: parSearch, type: CatCoursesModel.self)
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
            
            let valModel = modelValue as CatCoursesModel
          
            self!.currentUser = valModel
            
            self!.hasData = true
            
            
        }
        .store(in: &cancellables)
        }
    }
}


// MARK: - CatCourses
struct CatCoursesModel: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: CatCourseList?
    let error: JSONNull?
}

// MARK: - DataClass
struct CatCourseList: Encodable,Decodable,Hashable {
    let categoryCourses: [CourseCat]?
    let pagination: Pagination?
}

// MARK: - Course
struct CourseCat: Encodable,Decodable,Hashable {
    let id: Int?
    let name, image, status: String?
    let adminID: Int?
    let createdAt, updatedAt: String?
    let courses: [Course]?
    let rating: JSONNull?
    let categoryCourses: CategoryCourses2?

    enum CodingKeys: String, CodingKey {
        case id, name, image, status
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case courses, rating
        case categoryCourses = "category_courses"
    }
}

// MARK: - CategoryCourses
struct CategoryCourses2: Encodable,Decodable,Hashable {
    let id, categoryID, courseID: Int?
    let createdAt, updatedAt: String?
    let deletedAt: JSONNull?

    enum CodingKeys: String, CodingKey {
        case id
        case categoryID = "category_id"
        case courseID = "course_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
    }
}
