//
//  ForgotScreenMOdel.swift
//  CareershipUX
//
//  Created by Apple on 12/08/2022.
//


import Foundation
import Combine
import SwiftUI

class ForgotScreenViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var showProgress = false
    @Published var showAlert = false
    @Published var alertTxt = ""
    @Published var navTopasswordCreate = false
    @Published var currentValue = SignUpOTPData.init(status: nil, statusCode: 0, message: nil, data: nil, error: nil)
  
   
    
   func forgotPasswordUser(par:[String:String]) {
       
       showProgress = true
       NetworkManager.shared.postDataWithoutAuth(endpoint:.forgotPasswordLink, params: createParam.createParam(par: par), type: SignUpOTPData.self)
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
             
              // let valModel = modelValue as SignUpOTPData
               self!.navTopasswordCreate = true
            
           }
           .store(in: &cancellables)
       }
    
    
   func postResendCode(par:[String:String]) {
       
       showProgress = true
       NetworkManager.shared.postDataWithoutAuth(endpoint:.reSendeVCode, params: createParam.createParam(par: par), type: SignUpOTPData.self)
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
             
               let valModel = modelValue as SignUpOTPData
               self!.navTopasswordCreate = true
            
           }
           .store(in: &cancellables)
       }
}
//
//
struct ForgotModelResponse: Decodable, Hashable {



    var status : String?
    var statusCode : Int?
    var message : String?
    var data : ForgotModel?
    var error: String?



}
//
//
struct ForgotModel: Decodable, Hashable {

    
    var status:String?
    var statusCode:Int?
    var message:String?
    var data:String?
    var error:String?
    

}
//
//
//struct User: Decodable, Identifiable, Hashable {
//
//    var id: Int?
//    var full_name: String?
//    var email: String?
//    var role: String?
//    var status: String?
//    var created_at: String?
//    var updated_at: String?
//
//
//
//}
