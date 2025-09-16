//
//  OTPVerificationViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 19/09/2023.
//

import Foundation
import Combine

class OTPVerificationViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var showProgress = false
    @Published var showAlert = false
    @Published var alertTxt = ""
    @Published var navigateToNext = false
    @Published var otp = ""
    
    func postSignUpData(par:[String:String]) {
        showProgress = true
        NetworkManager.shared.postDataWithoutAuth(endpoint:.OTPVerify, params: createParam.createParam(par: par), type: SignUpOTPData.self)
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
        let valModel = modelValue as SignUpOTPData
        self!.navigateToNext = true
    }
    .store(in: &cancellables)
    }
    
}
