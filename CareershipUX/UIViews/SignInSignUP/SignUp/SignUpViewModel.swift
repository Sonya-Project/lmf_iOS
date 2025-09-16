//
//  SignUpViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/09/2023.
//

import SwiftUI
import Combine

class SignUpViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var showProgress = false
    @Published var showAlert = false
    @Published var alertTxt = ""
    @Published var currentValue = SignUpData.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
    @Published var isActiveForVerification = false
    @AppStorage("auth_token") var appAuthToken = ""
    @AppStorage("user_info") var appStorageUserInfo = Data()
    
    func printToken() {
        print(appAuthToken)
    }
    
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
                    break
                case .failure(let eror):
                    self.showAlert = true
                    self.alertTxt = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
        
    receiveValue: { [weak self] signUpModel in
        
        let model = signUpModel as SignUpData
        
        let userdetail = model.data?.user as? User ?? User.init(id: 0, full_name: "Hello ..", email: "", role: "", status: "", created_at: "", updated_at: "", phone: "", gender: "", identify_heritage_ethnicity: "", currently_do: "", country_of_joining: "", industry_experience: "", thing_you_support: "", nationality: "", image: "", password_reset_code: "", verification_status: "", subscriptionStatus: false)
        
        guard let modelData = try? JSONEncoder().encode(userdetail) else { return }
        self?.appStorageUserInfo = modelData
        self?.appAuthToken = model.data?.authentication ?? ""
        self!.isActiveForVerification = true
        self!.currentValue = model
        
    }
    .store(in: &cancellables)
    }
}

