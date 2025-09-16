//
//  EventDetailViewModel.swift
//  CareershipUX
//
//  Created by Apple on 12/09/2022.
//


import Foundation
import Combine
import SwiftUI
extension EventDetailScreen{
    
    
    @MainActor class EventDetailViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = HomeList.init(status: "", statusCode: 0, message: nil, data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false
        @Published var isActiveForlogin = false
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        func joinEvent(event_id:String){
            
            self.showProgress = true
            
            var paramDoc = ["event_id":event_id,"attending":"yes"]

            
            NetworkManager.shared.postDataWithAuth(endpoint: .joinEvent, params:convertModelToData(val:paramDoc) ?? Data(), type: genericModel.self)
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
                  
                    
                    
                       let valModel = modelValue as genericModel
                   
                    self!.hasData = true
                  
                    //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //self?.appStorageUserInfo = modelData
                    //self?.appAuthToken = valModel.data?.authentication ?? ""
            
                  //  self!.currentValue = valModel
                    
                    
                   
                         
                   
                         
                     
                    
                   
                }
                .store(in: &cancellables)

        }
        
    }
    
}
