//
//  UtilityConstants.swift
//  CareershipUX
//
//  Created by Apple on 02/08/2022.
//

import Foundation
import SwiftUI


struct UIUXMargin{
    
    static let small_xx = 5.0
    static let small_x = 10.0
    static let small = 15.0
    static let regular = 20.0
    static let medium = 25.0
    static let large = 30.0
    static let large_x = 35.0
    static let large_xx = 40.0
    static let large_xxl = 50.0
    static let large_xxll = 60.0
  
    
}

struct UIUXHeight{
    static let small_xx = 10.0
    static let small_x = 30.0
    static let small = 40.0
    static let regular = 50.0
    static let medium = 60.0
    static let large = 70.0
    static let large_x = 80.0
    static let large_xx = 90.0
    static let large_xxl = 100.0
    static let large_xxll = 120.0
    static let large_xlI = 150.0
    static let large_xlII = 300.0
    static let large_xlIII = 500.0
    static let large_xlIV = 650.0
    static let large_xlV = 800.0
    
    
}


var mentorshipSection_MasterClass_CourseDetailId = "0"

struct dataToTraverse{
    
    static var subStatus = false
    static var subType = ""
    static var onTimeShow = true
    
    
    static var datumVal = Datum.init(id: 0, fullName: "", email: "", ethnicity: "", identify: "", currentlyDo: "", country: "", linkedURL: "", industry: "", support: "", currentlyWork: "", programme: "", university: "", instructor: "", lastDate: "", duration: "", bio: "", mentoringGuide: "", termsCondition: "", image: "", status: "", userID: 0, createdAt: "", updatedAt: "", videos: nil)
    
   static var menteeRe = MenteeRequest.init(id: 0, menteeRequestID: 0, mentorRequestID: 0, status: "", createdAt: "", updatedAt: "", menteeRequestForm: nil)
    
    static var customPlistID = ""
    
    static var currentCatId = ""
    
    
    static var currentRole = ""
    
    static var eventDetailObj = UpcomingEvent.init(id: 0, name: "", upcomingEventDescription: "", startDate: "", endDate: "", tagCategory: "", image: "", adminID: 0, meetingLink: "", createdAt: "", updatedAt: "", deletedAt: "", eventRsvpUsers: nil,myRSVP: "no")
    
    static var courseObjFromList = CourseObj.init(customPlaylistID: 0, customPlaylistName: "", courseID: 0, courseName: "", courseImage: "", categoryID: 0, categoryName: "", categoryImage: "", interestTagID: 0, courseRating: "0" )
    
    
    
    static var videoDetail = VideoDetail.init(id: 0, link: "", title: "", videoDetailDescription: "", type: "", quiz_result: "", videoID: 0, createdAt: "", updatedAt: "")
    
    static var modelQuiz = [QuizElement.init(id: 0, title: "", mainTitle: "", passingMarks: "", perMcqsMarks: "", totalMarks: "", question: "", videoID: 0, videoDetailID: 0, courseID: 0, adminID: 0, createdAt: "", updatedAt: "", quizMcqs: [QuizMcq]())]
    
    static var modelResult = postResultModel(quiz_id: 0, video_detail_id: 0, result: "", marks: 0, total_marks: 0 )
    
    static var currentMentoringForm = MentorMenteeFOrm.init(role: "", full_name: "", email: "", ethnicity: "", identify: "", currently_do: "", country: "", linked_url: "", experience: "", support: "", currently_work: "", programme: "")
    
    static var userCurrentStatus = MentorStatusModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
    
}


struct MentorMenteeFOrm:Encodable,Decodable,Hashable {
    var role:String?
    var full_name:String?
    var email:String?
    var ethnicity:String?
    var identify:String?
    var currently_do:String?
    var country:String?
    var linked_url:String?
    var experience:String?
    var support:String?
    var currently_work:String?
    var programme:String?
    
}


struct postResultModel:Encodable,Decodable,Hashable {
var quiz_id:Int
//var video_id:Int
var video_detail_id:Int
//user_id:1
var result:String
var marks:Double
var total_marks:Double
}



/**
 retrieve model object from appstorage
 
 guard let appInfoData = try? JSONDecoder().decode(UUser.self,from:appSotargeUserInfo) else {return}
 
 print(appInfoData)
 
 userInfor = appInfoData
 
 print(userInfor)
 
 */
