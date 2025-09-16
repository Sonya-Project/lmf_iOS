//
//  SignUpMentor2ViewModel.swift
//  CareershipUX
//
//  Created by Apple on 07/09/2022.
//



import Foundation
import SwiftUI
import Combine

extension SignUpMentor2
{
    
 @MainActor class formViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var gotoLesson = false
     
     
     @Published var urlString = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @Published var currentValue = courseDetailData.init(status: "", statusCode: 0, message: "", dataObj: nil, error: nil)
     @Published var isReady = false
     @Published var hasData = false
//   @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//   @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
    
     
     var didSendRequest: AnyPublisher<Void, Never> {
             subject.eraseToAnyPublisher()
         }
         
         private let subject = PassthroughSubject<Void, Never>()
     
         
     
     
     func postMentorFOrm(par:MentorMenteeFOrm){
         
         self.showProgress = true
         
         var paramDoc = [
            "full_name":dataToTraverse.currentMentoringForm.full_name,
     "email":dataToTraverse.currentMentoringForm.email,
     "ethnicity":dataToTraverse.currentMentoringForm.ethnicity,
     "identify":dataToTraverse.currentMentoringForm.identify,
     "currently_do":dataToTraverse.currentMentoringForm.currently_do,
     "country":dataToTraverse.currentMentoringForm.country,
     "linked_url":dataToTraverse.currentMentoringForm.linked_url,
     "experience":dataToTraverse.currentMentoringForm.experience,
     "support":dataToTraverse.currentMentoringForm.support,
     "currently_work":dataToTraverse.currentMentoringForm.currently_work,
     "programme":dataToTraverse.currentMentoringForm.programme
         ]
     //minimum_contribution:lkj
         
         
         NetworkManager.shared.postDataWithAuth(endpoint: .postMentorForm, params:convertModelToData(val:paramDoc) ?? Data(), type: QuizUpdateModel.self)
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
               
                 
                 
            //     let valModel = modelValue as QuizUpdateModel
                 self!.hasData = true
                 //self!.isActiveForVerification = true
 //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //                self?.appStorageUserInfo = modelData
 //                self?.appAuthToken = valModel.data?.authentication ?? ""
         
               //  self!.currentValue = valModel
                
             }
             .store(in: &cancellables)

     }
     
     func postMenteeFOrm(par:MentorMenteeFOrm){
         
         self.showProgress = true
         
         var paramDoc = [
     "full_name":dataToTraverse.currentMentoringForm.full_name,
     "email":dataToTraverse.currentMentoringForm.email,
     "ethnicity":dataToTraverse.currentMentoringForm.ethnicity,
     "identify":dataToTraverse.currentMentoringForm.identify,
     "currently_do":dataToTraverse.currentMentoringForm.currently_do,
     "country":dataToTraverse.currentMentoringForm.country,
     "linked_url":dataToTraverse.currentMentoringForm.linked_url,
     "industry":dataToTraverse.currentMentoringForm.experience,
     "support":dataToTraverse.currentMentoringForm.support,
     "currently_work":dataToTraverse.currentMentoringForm.currently_work,
     "programme":dataToTraverse.currentMentoringForm.programme,
            "status":"approve"
         ]
     //minimum_contribution:lkj
         
         
         NetworkManager.shared.postDataWithAuth(endpoint: .postMenteeForm, params:convertModelToData(val:paramDoc) ?? Data(), type: QuizUpdateModel.self)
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
               
               
                 self?.isReady = true
            //     let valModel = modelValue as QuizUpdateModel
                 self?.hasData = true
                 //self!.isActiveForVerification = true
 //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //                self?.appStorageUserInfo = modelData
 //                self?.appAuthToken = valModel.data?.authentication ?? ""
                
               //  self!.currentValue = valModel
                 
                
             }
             .store(in: &cancellables)

     }
     
    
}
}
