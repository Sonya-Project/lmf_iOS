//
//  SignUpModel.swift
//  CareershipUX
//
//  Created by Apple on 14/08/2022.
//

import Foundation
import SwiftUI
import Combine
extension SignUpScreen {
    
 @MainActor class signViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     
     @Published var currentValue = SignUpData.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
//    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
//    @Published var hasData = false
//    @Published var isActiveForForgot = false
    @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    @AppStorage("auth_token") var appAuthToken = ""
    @AppStorage("user_info") var appStorageUserInfo = Data()
     
     
    func postSignUpData(par:[String:String]) {
        
        showProgress = true
        NetworkManager.shared.postDataWithoutAuth(endpoint: .signUP, params: createParam.createParam(par: par), type: SignUpData.self)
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
              
                let valModel = modelValue as SignUpData
                
                let userdetail = valModel.data?.user as? User ?? User.init(id: 0, full_name: "Hello ..", email: "", role: "", status: "", created_at: "", updated_at: "", phone: "", gender: "", identify_heritage_ethnicity: "", currently_do: "", country_of_joining: "", industry_experience: "", thing_you_support: "", nationality: "", image: "", password_reset_code: "", verification_status: "", subscriptionStatus: false)
                
                guard let modelData = try? JSONEncoder().encode(userdetail) else { return }
                self?.appStorageUserInfo = modelData
                self?.appAuthToken = valModel.data?.authentication ?? ""
                self!.isActiveForVerification = true
                self!.currentValue = valModel
               
            }
            .store(in: &cancellables)
        }
}
}
