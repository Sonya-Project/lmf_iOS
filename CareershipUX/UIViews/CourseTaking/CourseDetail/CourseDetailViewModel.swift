//
//  CourseDetailViewModel.swift
//  CareershipUX
//
//  Created by Apple on 31/08/2022.
//


import Foundation
import SwiftUI
import Combine

extension CourseDetailScreen {
    
 @MainActor class courseDetailViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var gotoLesson = false
     
     
     @Published var urlString = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @Published var currentValue = courseDetailData.init(status: "", statusCode: 0, message: "", dataObj: nil, error: nil)
     //    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
     @Published var hasData = false
//    @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
     func getVideoDetailDeatil(par:String){
         
         self.showProgress = true
         
         NetworkManager.shared.getDataWithAuthnAppendKey(endpoint: .getVideoDetail, params: par, type:courseDetailData.self)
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
               
                 let valModel = modelValue as courseDetailData
                 self!.isHomeViewActive = true
                 //self!.isActiveForVerification = true
 //             guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //             self?.appStorageUserInfo = modelData
 //             self?.appAuthToken = valModel.data?.authentication ?? ""
                
             self!.currentValue = valModel
            
                 let valString = self!.currentValue.dataObj?.getVideos().videoLink
                 
                 self!.urlString = valString ?? ""
                 
                 self!.hasData = true
                 
             }
             .store(in: &cancellables)
      
         
     }
     
     
     
     func getCourseDeatil(par:String){
         
         self.showProgress = true
         
         NetworkManager.shared.getDataWithAuthnAppendKey(endpoint: .getCourseDetail, params: (dataToTraverse.courseObjFromList.courseID ?? 0).description, type:courseDetailData.self)
             .sink { completion in
                 
               
                 
                 switch completion {
                     
                 case .failure(let err as ResponseError):
                     self.showProgress = false
                     self.showAlert = true
                     self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                     print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                 case .finished:
                    
                    // self.showAlert = true
                    // self.alertTxt = "Finished with Success"
                     print("Finished")
                 case .failure(let eror):
                     self.showProgress = false
                     self.showAlert = true
                     self.alertTxt = "Error:\(eror.localizedDescription)"
                     print("Error:\(eror.localizedDescription)")
                 }
             }
         
             receiveValue: { [weak self] modelValue in
               
                 let valModel = modelValue as courseDetailData
                // self!.isHomeViewActive = true
                 //self!.isActiveForVerification = true
 //             guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //             self?.appStorageUserInfo = modelData
 //             self?.appAuthToken = valModel.data?.authentication ?? ""
                
            // self!.currentValue = valModel
            
                 
                 
                 let valString = valModel.dataObj?.getVideos().videoLink
                 
                 self!.urlString = valString ?? ""
                 
                 
                 self?.getVideoDetailDeatil(par: (valModel.dataObj?.getVideos().id ?? 0).description)
                 
                // self!.hasData = true
                 
                 
                 
                 
                 
             }
             .store(in: &cancellables)
      
         
     }
     
}
}

// MARK: - HomeList
struct courseDetailData: Encodable,Decodable,Hashable {
    
    let status: String?
    let statusCode: Int?
    let message: String?
    let dataObj: DataClassCourse?
    let error: JSONNull?
    
    enum CodingKeys: String, CodingKey {
        case status = "status"
        case statusCode = "statusCode"
        case dataObj = "data"
        case message = "message"
        case error = "error"
    }
    
    
}


// MARK: - DataClass
struct DataClassCourse: Encodable,Decodable,Hashable {
    
    func getVideos()->CourseVideo{
        if videos?.count ?? 0 > 0
        {
            return self.videos?[0] ?? CourseVideo.init(id: 0, name: "", videoDescription: "", videoLink: "", image: "", isMultipart: "", achieveTitle: "", achieveDescription: "", certificateTitle: "", certificateDescription: "", youWillLearn: nil, videoCount: 0, rating: "", isQuiz: "", courseID: 0, adminID: 0, createdAt: "", updatedAt: "", deletedAt: nil, videoDetails: nil,requiredLevel: "",duration: "",quiz_result: "")
        }
       return CourseVideo.init(id: 0, name: "", videoDescription: "", videoLink: "", image: "", isMultipart: "", achieveTitle: "", achieveDescription: "", certificateTitle: "", certificateDescription: "", youWillLearn: nil, videoCount: 0, rating: "", isQuiz: "", courseID: 0, adminID: 0, createdAt: "", updatedAt: "", deletedAt: nil, videoDetails: nil,requiredLevel: "",duration: "",quiz_result: "")
    }
    let videos: [CourseVideo]?
    let pagination: Pagination?
}
// MARK: - Video
struct CourseVideo: Encodable,Decodable,Hashable {
    let id: Int?
    let name, videoDescription: String?
    let videoLink: String?
    let image, isMultipart, achieveTitle, achieveDescription: String?
    let certificateTitle, certificateDescription: String?
    let youWillLearn: YouWillLearn?
    let videoCount: Int?
    let rating: String?
    let isQuiz: String?
    let courseID, adminID: Int?
    let createdAt, updatedAt: String?
    let deletedAt: JSONNull?
    let videoDetails: [VideoDetail]?
    let requiredLevel:String?
    let duration:String?
    let quiz_result:String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case videoDescription = "description"
        case videoLink = "video_link"
        case image
        case isMultipart = "is_multipart"
        case achieveTitle = "achieve_title"
        case achieveDescription = "achieve_description"
        case certificateTitle = "certificate_title"
        case certificateDescription = "certificate_description"
        case youWillLearn = "you_will_learn"
        case videoCount = "video_count"
        case rating
        case isQuiz = "is_quiz"
        case courseID = "course_id"
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
        case videoDetails = "video_details"
        case requiredLevel = "required_level"
        case duration = "duration"
        case quiz_result="quiz_result"
    }
}

// MARK: - VideoDetail
struct VideoDetail: Encodable,Decodable,Hashable, Identifiable {
    let id: Int?
    let link: String?
    let title, videoDetailDescription, type,quiz_result: String?
    let videoID: Int?
    let createdAt, updatedAt: String?
    

    enum CodingKeys: String, CodingKey {
        case id, link, title
        case videoDetailDescription = "description"
        case type
        case videoID = "video_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case quiz_result = "quiz_result"
    }
}

// MARK: - YouWillLearn
struct YouWillLearn: Encodable,Decodable,Hashable {
    let dataArr: [String]?
    enum CodingKeys: String, CodingKey {
        case dataArr = "data"
    }
    
}

