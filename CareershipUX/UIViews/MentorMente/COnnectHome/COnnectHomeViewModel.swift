//
//  COnnectHomeViewModel.swift
//  CareershipUX
//
//  Created by Apple on 07/09/2022.
//

import Foundation
import SwiftUI
import Combine

extension ConnectHome {
    
 @MainActor class connectViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var startQuiz = false
     @Published var currentValue = MentorListData.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     @Published var currentValue2 = MenteeRequestData.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     @Published var hasData = false
     @Published var navToques = false
     @Published var showForm = false
     @Published var haveMenteeRequests = false
     @Published var haveSuggestedMentors = false
     @Published var justSHowMenteeMentor = false
     @Published var menteeID = 0
     //
     //     @Published var urlString = ""
     //     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
////    @Published var isActiveForForgot = false
//     @Published var isActiveForVerification = false
////    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
//     @AppStorage("auth_token") var appAuthToken = ""
//     @AppStorage("user_info") var appStorageUserInfo = Data()

     
     
     
     
     func getCurrentMenteeReq(val:String){
         
        
         
         NetworkManager.shared.getDataWithAuth(endpoint: .getMenteeRequests, params: "", type:MenteeRequestData.self)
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
                     self.alertTxt = "Error:\(String(describing: eror))"
                     print("Error:\(eror.localizedDescription)")
                 }
             }
         
             receiveValue: { [weak self] modelValue in
               
                   let valModel = modelValue as MenteeRequestData
              
                    //     self!.isActiveForVerification = true
                    //     guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //     self?.appStorageUserInfo = modelData
                    //     self?.appAuthToken = valModel.data?.authentication ?? ""
                
                    self!.currentValue2 = valModel
                    self!.haveMenteeRequests = true
                 
             }
             .store(in: &cancellables)
      
         
     }
     
    
     func getCurrentMentor(val:String){
         
        
         
         NetworkManager.shared.getDataWithAuth(endpoint: .getSuggestedMentor, params: "", type:MentorListData.self)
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
               
                   let valModel = modelValue as MentorListData
              
                    //     self!.isActiveForVerification = true
                    //     guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //     self?.appStorageUserInfo = modelData
                    //     self?.appAuthToken = valModel.data?.authentication ?? ""
                
                    self!.currentValue = valModel
                    self!.hasData = true
                 self!.haveSuggestedMentors = true
             }
             .store(in: &cancellables)
      
         
     }
     
     
      func getStatusOfUser(val:String){
          
          self.showProgress = true
          self.hasData = false
          self.haveSuggestedMentors = false
          self.haveMenteeRequests = false
            justSHowMenteeMentor = false
           menteeID = 0
          dataToTraverse.currentRole = ""
          
          
          NetworkManager.shared.getDataWithAuth(endpoint: .getUserStatus, params: "", type:MentorStatusModel.self)
              .sink { completion in
                  
                 // self.showProgress = false
                  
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
                
                    let valModel = modelValue as MentorStatusModel
               
                  dataToTraverse.userCurrentStatus = valModel
                  
                  
                  
                  
                  if valModel.data?.user?.role=="mentor"
                  {
                      dataToTraverse.currentRole = "mentor"
                      
                      if valModel.data?.user?.menteeRequestStatus == "approve"
                      {
                          self!.justSHowMenteeMentor = true
                          self!.menteeID = valModel.data?.user?.menteeRequestId ?? 0
                      }
                      else
                      {
                         
                      }
                      
                      self?.getCurrentMenteeReq(val: "")
                  }
                  else if valModel.data?.user?.role == "mentee"
                  {
                      
                     
                      dataToTraverse.currentRole = "mentee"
                      if valModel.data?.user?.mentorRequestStatus == "pending"
                      {
                          self?.showProgress = false
                          self?.showAlert = true
                          self?.alertTxt = "Your request to connect to mentor is under process."
                      }
                      else if valModel.data?.user?.mentorRequestStatus == "approve"
                      {
                          self!.justSHowMenteeMentor = true
                          self!.menteeID = valModel.data?.user?.mentorRequestId ?? 0
                          self?.getCurrentMentor(val: "")
                      }
                      else
                      {
                          self?.getCurrentMentor(val: "")
                      }
                      
                      
                  }else
                  if valModel.data?.user?.isRequestedForm=="yes"
                  {
                      self?.showProgress = false
                      dataToTraverse.currentRole = "mentor"
                      self?.showAlert = true
                      self?.alertTxt = "Your request for mentor is under process."
                  }
                  else
                  {
                      self?.showForm = true
                      dataToTraverse.currentRole = "none"
                  }
                   
                  
                  
              }
              .store(in: &cancellables)
       
          
      }
     
     
}
}



// MARK: - Quiz
struct MentorListData: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassMentor?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassMentor: Encodable,Decodable,Hashable {
    let data: [Datum]?
    let pagination: Pagination?
}

// MARK: - Datum
struct Datum: Encodable,Decodable,Hashable {
    let id: Int?
    let fullName, email, ethnicity, identify: String?
    let currentlyDo, country: String?
    let linkedURL: String?
    let industry: String?
    let support, currentlyWork, programme: String?
  //  let minimumContribution: String?
    let university, instructor, lastDate, duration: String?
    let bio, mentoringGuide, termsCondition, image: String?
    let status: String?
    let userID: Int?
    let createdAt, updatedAt: String?
    let videos: [CourseVideoMentor]?

    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case email, ethnicity, identify
        case currentlyDo = "currently_do"
        case country
        case linkedURL = "linked_url"
        case industry, support
        case currentlyWork = "currently_work"
        case programme
      //  case minimumContribution = "minimum_contribution"
        case university, instructor
        case lastDate = "last_date"
        case duration, bio
        case mentoringGuide = "mentoring_guide"
        case termsCondition = "terms_condition"
        case image, status
        case userID = "user_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case videos
    }
}

// MARK: - Video
struct CourseVideoMentor: Encodable,Decodable,Hashable {
    let id: Int?
    let name, videoDescription: String?
    let videoLink: String?
    let image, isMultipart, achieveTitle, achieveDescription: String?
    let certificateTitle, certificateDescription: String?
    let youWillLearn, youWillAchieve: YouWill?
    let lessons, requiredLevel, duration: String?
    let videoCount: Int?
    let rating: String?
    let isQuiz: String?
    let courseID, adminID: Int?
    let createdAt, updatedAt: String?
    let deletedAt: JSONNull?
    let mentorVideos: MentorVideos?
    let course: Course?
    let videoDetails: [VideoDetail]?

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
        case youWillAchieve = "you_will_achieve"
        case lessons
        case requiredLevel = "required_level"
        case duration
        case videoCount = "video_count"
        case rating
        case isQuiz = "is_quiz"
        case courseID = "course_id"
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
        case mentorVideos = "mentor_videos"
        case course
        case videoDetails = "video_details"
    }
}

// MARK: - Course



struct Course: Encodable,Decodable,Hashable {
    let id: Int?
    let name, image, status: String?
    let rating: String?
    let adminID: Int?
    let createdAt, updatedAt: String?
    let categories: [Course]?
    let categoryCourses: CategoryCourses?

    enum CodingKeys: String, CodingKey {
        case id, name, image, status, rating
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case categories
        case categoryCourses = "category_courses"
    }
}

// MARK: - CategoryCourses
struct CategoryCourses: Encodable,Decodable,Hashable {
    let id, categoryID, courseID: Int?
    let createdAt, updatedAt: String?
    let deletedAt: JSONNull?

    enum CodingKeys: String, CodingKey {
        case id
        case categoryID = "category_id"
        case courseID = "course_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
    }
}

// MARK: - MentorVideos
struct MentorVideos: Encodable,Decodable,Hashable {
    let id, videoID, mentorID: Int?
    let createdAt, updatedAt: String?
    let deletedAt: JSONNull?

    enum CodingKeys: String, CodingKey {
        case id
        case videoID = "video_id"
        case mentorID = "mentor_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case deletedAt = "deleted_at"
    }
}


// MARK: - YouWill
struct YouWill: Encodable,Decodable,Hashable {
    let data: [String]?
}






struct MentorStatusModel: Encodable,Decodable,Hashable  {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassMenting?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassMenting: Encodable,Decodable,Hashable  {
    let user: UserMenting?
}

// MARK: - User
struct UserMenting: Encodable,Decodable,Hashable  {
    let role,mentorRequestStatus,menteeRequestStatus, isRequestedForm: String?
    let menteeRequestId,mentorRequestId:Int?
    var subscriptionStatus: Bool?
    var subscriptionType: String?
}



struct MenteeRequestData: Encodable,Decodable,Hashable   {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassMenteeReq?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassMenteeReq: Encodable,Decodable,Hashable   {
    let data: [MenteeRequest]?
    let pagination: Pagination?
}

// MARK: - Datum
struct MenteeRequest: Encodable,Decodable,Hashable   {
    let id, menteeRequestID, mentorRequestID: Int?
    let status, createdAt, updatedAt: String?
    let menteeRequestForm: MenteeRequestForm?
    var message: String?

    enum CodingKeys: String, CodingKey {
        case id
        case menteeRequestID = "mentee_request_id"
        case mentorRequestID = "mentor_request_id"
        case status
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case menteeRequestForm = "mentee_request_form"
        case message
    }
}

// MARK: - MenteeRequestForm
struct MenteeRequestForm: Encodable,Decodable,Hashable   {
    let id,mentorRequestID: Int?
    let fullName, email, ethnicity, identify: String?
    let currentlyDo, country, linkedURL, industry: String?
    
    let support: String?
    let currentlyWorking: String?
    let programme: String?
    let minimumContribution: String?
    let status: String?
  
    let userID: Int?
    let createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case email, ethnicity, identify
        case currentlyDo = "currently_do"
        case country
        case linkedURL = "linked_url"
        case industry, support
        case currentlyWorking = "currently_working"
        case programme
        case minimumContribution = "minimum_contribution"
        case status
        case mentorRequestID = "mentor_request_id"
        case userID = "user_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
