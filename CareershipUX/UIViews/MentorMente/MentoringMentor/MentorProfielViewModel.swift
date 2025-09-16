//
//  MentorProfielViewModel.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import SwiftUI
import Combine
extension MentorProfile {
    
 @MainActor class mentorViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var gotoLesson = false
    
     
     
     @Published var urlString = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    // @Published var currentValue = QuizUpdateModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     //    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
     @Published var hasData = false
//    @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
    
     
     func postQuizResult(par:String){
         
         self.showProgress = true
         
         var paramDoc = ["mentor_id":par]

         
         NetworkManager.shared.postDataWithAuth(endpoint: .postConnectMentor, params:convertModelToData(val:paramDoc) ?? Data(), type: MentorConnectData.self)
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
               
                 
                 
                    let valModel = modelValue as MentorConnectData
                
                 self!.hasData = true
                 self!.isActiveForVerification = true
                 //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                 //self?.appStorageUserInfo = modelData
                 //self?.appAuthToken = valModel.data?.authentication ?? ""
         
               //  self!.currentValue = valModel
                 
                 
                
                      
                
                      
                  
                 
                
             }
             .store(in: &cancellables)

     }
     
}
}

struct MentorConnectData: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: String?
    //let error: JSONNull?
}
