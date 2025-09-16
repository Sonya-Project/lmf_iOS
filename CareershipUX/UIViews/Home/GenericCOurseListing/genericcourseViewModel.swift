//
//  genericcourseViewModel.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//
import Foundation
import Combine
import SwiftUI
extension GenericCOurseListing
{
    
    @MainActor class crListViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = coursesListModelGen.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false

      //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
      //  @AppStorage("auth_token") var appAuthToken = ""
      //  @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        
        @Published var isActiveForCatList = false
        
    
        func getCategoryList(parSearch:String)
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuthnSearch(endpoint: .allCourses, params: parSearch, type: coursesListModelGen.self)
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
            
            let valModel = modelValue as coursesListModelGen
            guard let modelData = try? JSONEncoder().encode(valModel) else {return}
            
            
            self!.currentUser = valModel
            
            self!.hasData = true
            
            
        }
        .store(in: &cancellables)
        }
    }
}


struct coursesListModelGen:Encodable,Decodable,Hashable{
    
    let status: String?
    let statusCode: Int?
    let message: String?
    var data: InterestBaseCourseList2?
    let error: JSONNull?
    
}
//
//
struct InterestBaseCourseList2:Encodable,Decodable,Hashable{
    
    var courses:[CourseObj]?
    
}
