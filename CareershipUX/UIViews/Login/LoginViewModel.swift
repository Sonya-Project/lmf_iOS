//
//  LoginViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI
import Combine

class LoginViewModel: ObservableObject {
    
    @Published var showProgress: Bool = false
    @Published var showAlert: Bool = false
    @Published var errorText: String = ""
    @AppStorage("user_info") var appStorageUserInfo = Data()
    @Published var user: User?
    private var cancellables = Set<AnyCancellable>()
    @AppStorage("auth_token") var authToken = ""
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
    
    func loginUser(parameter: [String: String]) {
        self.showProgress = true
        NetworkManager.shared.postDataWithoutAuth(endpoint: .login, params: createParam.createParam(par: parameter), type: UserResponse.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                self.showProgress = false
                switch completion {
                case .failure(let err as ResponseError):
                    self.showAlert = true
                    self.errorText = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                case .finished:
                    break
                case .failure(let eror):
                    self.showAlert = true
                    self.errorText = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
    receiveValue: { [weak self] userModel in
        
        let model = userModel as UserResponse
        
        let userDetails = model.data?.user as? User ?? User.init(id: 0, full_name: "Hello ..", email: "", role: "", status: "", created_at: "", updated_at: "", phone: "", gender: "", identify_heritage_ethnicity: "", currently_do: "", country_of_joining: "", industry_experience: "", thing_you_support: "", nationality: "", image: "", password_reset_code: "", verification_status: "", subscriptionStatus: false)
        
        guard let modelData = try? JSONEncoder().encode(userDetails) else {return}
        self?.user = model.data?.user
        self?.appStorageUserInfo = modelData
        self?.isLoggedIn = true
        self?.authToken = model.data?.authentication ?? ""
        NotificationCenter.default.post(name: NSNotification.Name("LoginUser"), object: nil)
    }
    .store(in: &cancellables)
    }
    
}

