//
//  ProfileViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 03/10/2023.
//

import Foundation
import Combine
import SwiftUI
import Alamofire
import SwiftyJSON

@MainActor
class ProfileViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var profile: UserProfileResponse?
    @Published var profileInterest: [ProfileUserInterestTag] = []
    @Published var userInterestTags: [String] = []
    @Published var otherQuestionAnswer: [String: String] = [:]
    @AppStorage ("auth_token") var auth_token = ""
    @Published var offset: CGFloat = 0.0
    @Published var lastOffset: CGFloat = 0.0
    
    
    @Published var requestMessage: String = ""
    @Published var requestOffset: CGFloat = 0.0
    @Published var requestLastOffset: CGFloat = 0.0
    @Published var isRequestSent: Bool = false
    
    private var dispatchGroup: DispatchGroup?
    @Published var ethnicities: [String] = []
    @Published var currentlyDo: [String] = []
    @Published var countries: [String] = []
    
    var connectedUsers = [Int]()
    @Published var connectedUserFound: Bool = false
    
    func checkConnectedusers(id: Int){
        if connectedUsers.contains(where: { $0 == id }) {
            connectedUserFound = true
        }
    }
    
    func getConnectedAllConnections(id: Int) {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getAllConnectedUsers, params: nil, type: AllConnectedUsersModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                let data = model.data?.data ?? []
                data.forEach { connectUserModel in
                    self.connectedUsers.append(connectUserModel.connectedUsers?.id ?? 0)
                    self.checkConnectedusers(id: id)
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getProfile() {
        isLoading = true
        let endpoint: Endpoint = .getProfile
        let baseURL = NetworkManager.shared.baseURL.appending(endpoint.rawValue)
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        
        self.makeProfileRequest(request: request)
    }
    
    func getProfile(id: Int) {
        isLoading = true
        let endpoint: Endpoint = .getUserProfile
        let baseURL = NetworkManager.shared.baseURL.appending("\(endpoint.rawValue)/\(id)")
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        
        self.makeProfileRequest(request: request)
    }
    
    func makeProfileRequest(request: URLRequest) {
        NetworkManager.shared.makeRequest(request: request)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .finished:
                    self.isLoading = false
                case .failure(let error):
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
                
                guard let profileData = json["data"] as? [String: Any] else {return}
                self.mapUserDictIntoModel(dictionay: profileData)
            }
            .store(in: &cancellables)
    }
    
    func getMentorMenteeProfile(id: Int) {
        isLoading = true
        let endpoint: Endpoint = .getUserDetail
        let baseURL = NetworkManager.shared.baseURL.appending("\(endpoint.rawValue)/\(id)")
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        
        self.makeMentorMenteeProfileRequest(request: request)
    }
    
    func makeMentorMenteeProfileRequest(request: URLRequest) {
        NetworkManager.shared.makeRequest(request: request)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .finished:
                    self.isLoading = false
                case .failure(let error):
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
                
                guard let profileData = json["data"] as? [String: Any] else {return}
                guard let userDetail = profileData["userDetails"] as? [String: Any] else {return}
                self.mapUserDictIntoModel(dictionay: userDetail)
            }
            .store(in: &cancellables)
    }
    
    func getOtherQuestionsAnswers(string: String?) {
        if let data = string?.data(using: .utf8) {
            do {
                if let jsonArray = try JSONSerialization.jsonObject(with: data, options : .allowFragments) as? Dictionary<String,String> {
                    otherQuestionAnswer = jsonArray // use the json here
                } else {
                    print("bad json")
                }
            } catch let error as NSError {
                print(error)
            }
        }
    }
    
    
    func updateProfileImage(image: UIImage,completion: @escaping (()->Void)) {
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
            self.isLoading = false
//            let id = user["id"] as? Int
//            let fullName = user["full_name"] as? String
//            let gender = user["gender"] as? String
//            let ethnicity = user["identify_heritage_ethnicity"] as? String
//            let currentlyDo = user["currently_do"] as? String
//            let about = user["about"] as? String
//            var socialLink: SocialLinks?
//            if let socialLinks = user["social_links"] as? [String: Any] {
//                let instagram =  socialLinks["instagram"] as? String
//                let linkedin =  socialLinks["linkedin"] as? String
//                let tiktok =  socialLinks["tiktok"] as? String
//                let twitter =  socialLinks["twitter"] as? String
//                socialLink = SocialLinks(instagram: instagram,tiktok: tiktok, twitter: twitter, linkedin: linkedin)
//            }
//            let nationality = user["nationality"] as? String
////            if let interestTags = user["userInterestTags"] as? [[String: Any]] {
////                for interestTag in interestTags {
////                    let tag = interestTag["interest_tag"] as? [String: Any] ?? [:]
////                    let interestTag = InterestTag(id: tag["id"] as? Int,
////                                                  name: tag["name"] as? String,
////                                                  image: tag["image"] as? String,
////                                                  status: tag["status"] as? String,
////                                                  adminId: tag["admin_id"] as? Int)
////                    let profileTag = ProfileUserInterestTag(interestTag: interestTag)
////                    self.profileInterest.append(profileTag)
////                }
////            }
//            let tags = user["interestTags"] as? String
//            if let questions = user["other_question_answer"] as? [String: Any] {
//                for (key,value) in questions {
//                    self.otherQuestionAnswer[key] = value as? String
//                }
//            }
//            let image = user["image"] as? String
//            let verificationStatus = user["verification_status"] as? String
//            let profileVerificationStatus = user["profile_verification_status"] as? String
//            
//            let profile = UserProfileResponse(id: id,
//                                              fullName: fullName,
//                                              email: nil,
//                                              gender: gender,
//                                              ethnicity: ethnicity,
//                                              currentlyDo: currentlyDo,
//                                              about: about,
//                                              socialLinks: socialLink,
//                                              nationality: nationality,
//                                              userInterestTags: self.profileInterest,
//                                              interestTags: tags,
//                                              image: image,
//                                              verificationStatus: verificationStatus,
//                                              profileVerificationStatus: profileVerificationStatus)
            let image = user["image"] as? String
            self.profile?.image = image
            completion()
        }
        .store(in: &cancellables)

    }
    
    
    
    
    func getValues() {
        self.isLoading = true
        dispatchGroup = DispatchGroup()
        
        dispatchGroup?.enter()
        getEthnicities()
        
        dispatchGroup?.enter()
        getCurrentlyDo()
        
        dispatchGroup?.enter()
        getCountries()
        
        dispatchGroup?.notify(queue: .main) {
            self.isLoading = false
            if self.errorMessage != "" {
                self.isFailed = true
            }
        }
    }
    
    func getEthnicities() {
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"ethnicity"], type: ListOfValueResponse.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.dispatchGroup?.leave()
            case .failure(let error):
                self.dispatchGroup?.leave()
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                let values = model.data ?? []
                let x = values.map{$0.values ?? ""}
                self.ethnicities = x
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getCurrentlyDo() {
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"currently_do"], type: ListOfValueResponse.self).sink { completion in
            switch completion {
            case .finished:
                self.dispatchGroup?.leave()
            case .failure(let error):
                self.dispatchGroup?.leave()
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                let values = model.data ?? []
                self.currentlyDo = values.map{$0.values ?? ""}
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getCountries() {
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"country"], type: ListOfValueResponse.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.dispatchGroup?.leave()
            case .failure(let error):
                self.dispatchGroup?.leave()
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                let values = model.data ?? []
                self.countries = values.map{$0.values ?? ""}
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func reportUser(userID: Int,description: String) {
        self.isLoading = true
        let parameter: [String: Any] = ["report_on_user_id":userID,
                                        "description":description]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .registerReportOnUser, params: requestData, type: ReportUserResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                withAnimation {
                    self.offset = 0
                    self.lastOffset = 0
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    
    func mapUserDictIntoModel(dictionay: [String: Any]) {
        let id = dictionay["id"] as? Int
        let fullName = dictionay["full_name"] as? String
        let gender = dictionay["gender"] as? String
        let ethnicity = dictionay["identify_heritage_ethnicity"] as? String
        let currentlyDo = dictionay["currently_do"] as? String
        let about = dictionay["about"] as? String
        var socialLink: SocialLinks?
        if let socialLinks = dictionay["social_links"] as? [String: Any] {
            let instagram =  socialLinks["instagram"] as? String
            let linkedin =  socialLinks["linkedin"] as? String
            let tiktok =  socialLinks["tiktok"] as? String
            let twitter =  socialLinks["twitter"] as? String
            socialLink = SocialLinks(instagram: instagram,tiktok: tiktok, twitter: twitter, linkedin: linkedin)
        }
        let nationality = dictionay["nationality"] as? String
        if let interestTags = dictionay["userInterestTags"] as? [[String: Any]] {
            for interestTag in interestTags {
                let tag = interestTag["interest_tag"] as? [String: Any] ?? [:]
                let interestTag = InterestTag(id: tag["id"] as? Int,
                                              name: tag["name"] as? String,
                                              image: tag["image"] as? String,
                                              status: tag["status"] as? String,
                                              adminId: tag["admin_id"] as? Int)
                let profileTag = ProfileUserInterestTag(interestTag: interestTag)
                self.profileInterest.append(profileTag)
            }
        }
        let tags = dictionay["interestTags"] as? String
        if let questions = dictionay["other_question_answer"] as? [String: Any] {
            for (key,value) in questions {
                self.otherQuestionAnswer[key] = value as? String
            }
        }
        let image = dictionay["image"] as? String
        let verificationStatus = dictionay["verification_status"] as? String
        let profileVerificationStatus = dictionay["profile_verification_status"] as? String
        
        let profile = UserProfileResponse(id: id,
                                          fullName: fullName,
                                          email: nil,
                                          gender: gender,
                                          ethnicity: ethnicity,
                                          currentlyDo: currentlyDo,
                                          about: about,
                                          socialLinks: socialLink,
                                          nationality: nationality,
                                          userInterestTags: self.profileInterest,
                                          interestTags: tags,
                                          image: image,
                                          verificationStatus: verificationStatus,
                                          profileVerificationStatus: profileVerificationStatus)
        self.profile = profile
    }
    
    func connectUser(id: Int,completion: @escaping (()->Void)) {
        self.isLoading = true
        let requestModel = SendConnectRequest(userID: id)
        NetworkManager.shared.postDataWithAuth(endpoint: .sendConnectRequest, params: convertModelToData(val: requestModel) ??  Data(), type: InterestBaseConnectModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                completion()
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
        
    }
    
    func sendMentorRequest(id: Int,message: String) {
        let parameter = ["mentor_id":"\(id)","message": message]
        NetworkManager.shared.postDataWithAuth(endpoint: .postConnectMentor, params: convertModelToData(val: parameter) ??  Data(), type: MentorConnectData.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                self.requestMessage = ""
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                withAnimation {
                    self.requestOffset = 0.0
                    self.requestLastOffset = 0.0
                    self.isRequestSent = true
                }
            } else {
                withAnimation {
                    self.requestOffset = 0.0
                    self.requestLastOffset = 0.0
                    self.isRequestSent = true
                }
                self.isFailed = true
                self.errorMessage = model.message ?? ""
                self.requestMessage = ""
            }
        }
        .store(in: &cancellables)
    }
}


struct ProfileResponseModel:Codable {
    var statusCode: Int?
    var data: UserProfileResponse?
    var status: String?
    var message: String?
    var error: String?
}


struct ProfilePicUpdateResponseModel: Codable {
    var statusCode: Int?
    var data: ProfilePicUpdateDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct ProfilePicUpdateDataResponseModel: Codable {
    var user: UserProfileResponse?
}

struct ReportUserResponseModel:Codable {
    var statusCode: Int?
    var data: ReportUser?
    var status: String?
    var message: String?
    var error: String?
}


//struct MentorConnectRequest
