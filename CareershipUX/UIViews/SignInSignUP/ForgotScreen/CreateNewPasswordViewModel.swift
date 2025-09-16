//
//  CreateNewPasswordViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 19/09/2023.
//

import Foundation
import Combine

class CreateNewPasswordViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var showProgress = false
    @Published var showAlert = false
    @Published var alertTxt = ""
    @Published var navTopasswordCreate = false
    @Published var currentValue = SignUpOTPData.init(status: nil, statusCode: 0, message: nil, data: nil, error: nil)
    @Published var hasData = false


    func updatePasswordUser(par:sendParamUpdatePassword) {
       var paramDoc = [  "email":par.email,
                         "resetCode" : par.resetCode,
                         "new_password" : par.new_password]
       showProgress = true
       NetworkManager.shared.postDataParamsWithoutAUth(endpoint:.updatePassword, params:convertModelToData(val:paramDoc) ?? Data(), type: SignUpOTPData.self)
           .sink { completion in
               self.showProgress = false
               
               switch completion {
               case .failure(let err as ResponseError):
                   self.showAlert = true
                   self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                   print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
               case .finished:
                   break
                   print("Finished")
               case .failure(let eror):
                   self.showAlert = true
                   self.alertTxt = "Error:\(eror.localizedDescription)"
                   print("Error:\(eror.localizedDescription)")
               }
           }
           receiveValue: { [weak self] modelValue in
               self!.navTopasswordCreate = true
               self!.hasData = true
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
                   break
               case .failure(let eror):
                   self.showAlert = true
                   self.alertTxt = "Error:\(eror.localizedDescription)"
                   print("Error:\(eror.localizedDescription)")
               }
           }
       
           receiveValue: { [weak self] modelValue in
               self!.navTopasswordCreate = true
               self!.hasData = true
           }
           .store(in: &cancellables)
       }

}
