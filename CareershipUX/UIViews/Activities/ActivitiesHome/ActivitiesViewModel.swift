//
//  ActivitiesViewModel.swift
//  CareershipUX
//
//  Created by Apple on 11/09/2022.
//

import Foundation
import Combine
import SwiftUI
extension ActivitiesHoem{
    
    
    @MainActor class ActivityViewModel: ObservableObject {
        
        private var cancellables = Set<AnyCancellable>()
        @Published var currentUser = ActivitiyDataModelS.init(status: "", statusCode: 0, message: nil, data: nil, error: nil)
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @Published var hasData = false
        @Published var isActiveForCourseDetail = false
        @Published var isActiveForlogin = false
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        
        
        @Published var hasCategories = false
        @Published var hasIntrCourses = false
        @Published var hasCustomCourses = false
        @Published var hasEvents = false
        @Published var hasTestimonials = false
        @Published var hasrecentJoined = false
        
        
        
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        func getHomeData()
        {
            
            showProgress = true
            NetworkManager.shared.getDataWithAuth(endpoint: .getActivities, params: nil, type: ActivitiyDataModelS.self)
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
            
            let valModel = modelValue as ActivitiyDataModelS
            self?.currentUser = valModel
         //   guard let modelData = try? JSONEncoder().encode(valModel) else {return}
            
            
            
            
         
            if valModel.data?.courses?.count ?? 0 > 0
            {
                self!.hasCustomCourses = true
            }
           
            if valModel.data?.myEvents?.count ?? 0 > 0
            {
                self!.hasEvents = true
            }
            
//            if valModel.data?.role=="mentor"
//            {
//                dataToTraverse.currentRole = "mentor"
//            }
//            else if valModel.data?.role=="mentee"
//            {
//                dataToTraverse.currentRole = "mentee"
//            }
//            else
//            {
//                dataToTraverse.currentRole = ""
//            }
            
            self!.hasData = true
            self!.currentUser = valModel
            
            }
        .store(in: &cancellables)
        }
    }
    
}


// MARK: - ActivitiyDataModel
struct ActivitiyDataModelS: Encodable,Decodable,Hashable {

    let status: String?
    let statusCode: Int?
    let message: String?
    let data: ActivityModelDataS?
    let error: JSONNull?
    
}

// MARK: - DataClass
struct ActivityModelDataS: Encodable,Decodable,Hashable {
    let courses: [DataCourse]?
    let myEvents: [MyEvent]?
}

// MARK: - DataCourse
struct DataCourse: Encodable,Decodable,Hashable {
    let id, categoryID, courseID, videoID: Int?
       let videoDetailID, quizID, userID: Int?
       let result, createdAt, updatedAt: String?
       let course: CourseElement?
       let courseProgress: CourseProgress?

       enum CodingKeys: String, CodingKey {
           case id
           case categoryID = "category_id"
           case courseID = "course_id"
           case videoID = "video_id"
           case videoDetailID = "video_detail_id"
           case quizID = "quiz_id"
           case userID = "user_id"
           case result
           case createdAt = "created_at"
           case updatedAt = "updated_at"
           case course
           case courseProgress = "course_progress"
       }
}

struct CourseElement: Encodable,Decodable,Hashable {
    let id: Int
    let name, image, status: String
    let rating: String?
    let adminID: Int
    let createdAt, updatedAt: String
    let categories: [CourseElement]?
   // let categoryCourses: CategoryCourses?

    enum CodingKeys: String, CodingKey {
        case id, name, image, status, rating
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case categories
      //  case categoryCourses = "category_courses"
    }
}

// MARK: - CourseProgress
struct CourseProgress: Encodable,Decodable,Hashable {
    let totalVideos, totalWatchedVideo, totalPassVideo: Int?

    enum CodingKeys: String, CodingKey {
        case totalVideos = "total_videos"
        case totalWatchedVideo = "total_watched_video"
        case totalPassVideo = "total_pass_video"
    }
}

// MARK: - MyEvent
struct MyEvent: Encodable,Decodable,Hashable {
    let id, userID, eventID: Int?
    let attending, createdAt: String?
    let updatedAt: String?
    let event: UpcomingEvent?
    let userRsvp: [userDetailE]?
 

    enum CodingKeys: String, CodingKey {
        case id
        case userID = "user_id"
        case eventID = "event_id"
        case attending
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case event
        case userRsvp = "user_rsvp"
//
    }
}

