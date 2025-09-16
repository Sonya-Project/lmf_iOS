//
//  StartQuizModel.swift
//  CareershipUX
//
//  Created by Apple on 02/09/2022.
//

import Foundation
import SwiftUI
import Combine

extension StartQuizScreen {
    
 @MainActor class quizViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var startQuiz = false
     @Published var currentValue = QuizModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     @Published var hasData = false
     @Published var navToques = false
     
     
     //
     //     @Published var urlString = ""
     //     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
////    @Published var isActiveForForgot = false
//     @Published var isActiveForVerification = false
////    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
//     @AppStorage("auth_token") var appAuthToken = ""
//     @AppStorage("user_info") var appStorageUserInfo = Data()

    
     func getCurrentVideoQuiz(){
         
         self.showProgress = true
         
         NetworkManager.shared.getDataWithAuthnAppendID(endpoint: .getQuizOfDetaildVideo, params: (dataToTraverse.videoDetail.id ?? 0).description, type:QuizModel.self)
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
               
                   let valModel = modelValue as QuizModel
              
                    //     self!.isActiveForVerification = true
                    //     guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //     self?.appStorageUserInfo = modelData
                    //     self?.appAuthToken = valModel.data?.authentication ?? ""
                
                    self!.currentValue = valModel
                    self!.hasData = true
                 
             }
             .store(in: &cancellables)
      
         
     }
     
     
}
}


// MARK: - Quiz
struct QuizModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassQuizModel?
    let error: JSONNull?
}


// MARK: - DataClass
struct DataClassQuizModel: Encodable,Decodable,Hashable  {
    let quiz: [QuizElement]
    let pagination: Pagination?
}


// MARK: - QuizElement
struct QuizElement: Encodable,Decodable,Hashable  {
    let id: Int
    let title, mainTitle, passingMarks, perMcqsMarks: String?
    let totalMarks, question: String?
    let videoID, videoDetailID, courseID, adminID: Int?
    
    let createdAt, updatedAt: String?
    let quizMcqs: [QuizMcq]?
    
    enum CodingKeys: String, CodingKey {
        case id, title
        case mainTitle = "main_title"
        case passingMarks = "passing_marks"
        case perMcqsMarks = "per_mcqs_marks"
        case totalMarks = "total_marks"
        case question
        case videoID = "video_id"
        case videoDetailID = "video_detail_id"
        case courseID = "course_id"
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case quizMcqs = "quiz_mcqs"
    }
}

// MARK: - QuizMcq
struct QuizMcq: Encodable,Decodable,Hashable  {
    let id: Int?
    let choices, type, isCorrect: String?
    let quizID, videoID, courseID: Int?
    let createdAt, updatedAt: String?
    let isSelected : Bool?
    enum CodingKeys: String, CodingKey {
        case id, choices, type
        case isCorrect = "is_correct"
        case quizID = "quiz_id"
        case videoID = "video_id"
        case courseID = "course_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case isSelected = "is-select"
    }
}
