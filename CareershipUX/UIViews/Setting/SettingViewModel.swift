//
//  SettingViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 06/11/2023.
//

import SwiftUI
import Combine

class SettingViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    @Published var emailTxt: String = ""
    @Published var contactOffset: CGFloat = 0.0
    @Published var contactLastOffset: CGFloat = 0.0
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
    
    
    func logoutUser() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .logout, params: nil, type: genericModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
            receiveValue: { model in
                if model.statusCode ?? 0 == 200 {
                    NotificationCenter.default.post(name: NSNotification.Name("Logout"), object: nil)
                    self.isLoggedIn = false
                } else {
                    self.isFailed = true
                    self.errorMessage = "\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func contactUsEmail(email:String,message:String){
        self.isLoading = true
        let parameter = ["email":email,"description":message]
        NetworkManager.shared.postDataWithAuth(endpoint: .sendEMail, params:convertModelToData(val:parameter) ?? Data(), type: genericModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                case .finished:
                    self.isLoading = false
                case .failure(let error):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(error.localizedDescription)"
                    print("Error:\(error.localizedDescription)")
                }
            }
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 || model.statusCode ?? 0 == 201 {
                    withAnimation {
                        self?.contactOffset = 0
                        self?.contactLastOffset = 0
                    }
                    self?.isFailed = true
                    self?.errorMessage = "Email Sent"
                } else {
                    self?.isFailed = true
                    self?.errorMessage = model.message ?? ""
                }
            }
            .store(in: &cancellables)
    }
    
    func deleteAccount(){
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .deleteAccount, params: "", type: genericModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
            receiveValue: { model in
                if model.statusCode ?? 0 == 200 {
                    NotificationCenter.default.post(name: NSNotification.Name("Logout"), object: nil)
                    self.isLoggedIn = false
                } else {
                    self.isFailed = true
                    self.errorMessage = "\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func updateProfileImage(image: UIImage,completion: @escaping ((String?)->Void)) {
        self.isLoading = true
        NetworkManager.shared.postImageWithData(endpoint: .updateProfile,method: .put,image: image, parameters: [:])
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                print(error)
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { data in
            guard let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else  { return }
            guard let code = json["statusCode"] as? Int, code == 200 else {
                self.isFailed = true
                self.errorMessage = (json["message"] as? String) ?? ""
                return
            }
            
            guard let uploadProfileData = json["data"] as? [String: Any] else {return}
            guard let user = uploadProfileData["user"] as? [String: Any] else { return }
            
            let image = user["image"] as? String
            completion(image)
        }
        .store(in: &cancellables)

    }
}
