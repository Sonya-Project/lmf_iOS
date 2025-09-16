//
//  QuizQuestionViewModel.swift
//  CareershipUX
//
//  Created by Apple on 03/09/2022.
//

import SwiftUI
import Combine
extension QuizQuestionsScreen {
    
 @MainActor class quizQueViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var gotoLesson = false
     
     
     
     @Published var urlString = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @Published var currentValue = QuizUpdateModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     //    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
     @Published var hasData = false
//    @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
    
     
     func postQuizResult(par:postResultModel){
         
         self.showProgress = true
         
         var paramDoc = ["quiz_id":dataToTraverse.modelResult.quiz_id.description,
                         "video_detail_id":dataToTraverse.modelResult.video_detail_id.description,
                         "result":dataToTraverse.modelResult.result.description,
                         "marks":dataToTraverse.modelResult.marks.description,
                         "total_marks":dataToTraverse.modelResult.total_marks.description
         ]

         
         NetworkManager.shared.postDataWithAuth(endpoint: .postQuizResult, params:convertModelToData(val:paramDoc) ?? Data(), type: QuizUpdateModel.self)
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
               
                 
                 
                 let valModel = modelValue as QuizUpdateModel
                 self!.hasData = true
                 //self!.isActiveForVerification = true
 //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //                self?.appStorageUserInfo = modelData
 //                self?.appAuthToken = valModel.data?.authentication ?? ""
         
                 self!.currentValue = valModel
                
             }
             .store(in: &cancellables)

     }
     
}
}


// MARK: - Quiz
struct QuizUpdateModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassObjRec?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassObjRec: Codable {
    let videoID: JSONNull?
    let id: Int?
    let quizID, videoDetailID, result, marks: String?
    let totalMarks: String?
    let userID: Int?
    let updatedAt, createdAt: String?

    enum CodingKeys: String, CodingKey {
        case videoID = "video_id"
        case id
        case quizID = "quiz_id"
        case videoDetailID = "video_detail_id"
        case result, marks
        case totalMarks = "total_marks"
        case userID = "user_id"
        case updatedAt = "updated_at"
        case createdAt = "created_at"
    }
}
