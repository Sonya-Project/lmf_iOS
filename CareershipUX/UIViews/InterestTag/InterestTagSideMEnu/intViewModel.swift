//
//  intViewModel.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import Foundation
import SwiftUI
import Combine

extension IntrstTagSetting{
    
    @MainActor class interestViewModel: ObservableObject {

        private var cancellables = Set<AnyCancellable>()
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
       
        @Published var currentValue = [interestObj]()
        //    @Published var showProgress = false
   //    @Published var showAlert = false
   //    @Published var alertTxt = ""
        @Published var hasData = false
   //    @Published var isActiveForForgot = false
        @Published var isActiveForVerification = false
   //    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        func postInterestTag(par:[String]){
            
            
            NetworkManager.shared.postDataWithAuth(endpoint: .addInterestTg, params:convertModelToData(val:postInterestTags.init(interest_tag_ids: par)) ?? Data(), type: interestObjRec.self)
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
                  
                    let valModel = modelValue as interestObjRec
                    self!.isHomeViewActive = true
                    //self!.isActiveForVerification = true
    //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
    //                self?.appStorageUserInfo = modelData
    //                self?.appAuthToken = valModel.data?.authentication ?? ""
            
    //                self!.currentValue = valModel
                   
                }
                .store(in: &cancellables)
        
            
        }
        
        
       func getInterestData(par:[String:String]) {
           
           showProgress = true
           NetworkManager.shared.getDataWithAuth(endpoint: .getInterestTg, params: "", type: interestData.self)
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
                 
                   let valModel = modelValue as interestData
                   
                   self!.currentValue = valModel.data?.interestTags ?? [interestObj]()
   //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
   //                self?.appStorageUserInfo = modelData
   //                self?.appAuthToken = valModel.data?.authentication ?? ""
                   self!.hasData = true
   //                self!.currentValue = valModel
                  
               }
               .store(in: &cancellables)
           }
   }
   }
