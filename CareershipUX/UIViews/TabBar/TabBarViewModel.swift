//
//  TabBarViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 06/10/2023.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class TabBarViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    @Published var profile: UserProfileResponse?
    @Published var badgeCount: Int = 0
    @AppStorage ("auth_token") var auth_token = ""
    @Published var selectedTab: Tab = .connect
    
    init() {
        //addRefreshChatObserver()
    }
    
//    func addRefreshChatObserver() {
//        NotificationCenter.default.addObserver(self, selector: #selector(messageReciever), name: Notification.Name("LoadChatList"), object: nil)
//    }
    
    func getProfile() {
        isLoading = true
        let endpoint: Endpoint = .getProfile
        let baseURL = NetworkManager.shared.baseURL.appending(endpoint.rawValue)
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        
        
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
                
                let id = profileData["id"] as? Int
                let fullName = profileData["full_name"] as? String
                let email = profileData["email"] as? String
                let gender = profileData["gender"] as? String
                let ethnicity = profileData["identify_heritage_ethnicity"] as? String
                let currentlyDo = profileData["currently_do"] as? String
                let about = profileData["about"] as? String
                var socialLink: SocialLinks?
                if let socialLinks = profileData["social_links"] as? [String: Any] {
                    let instagram =  socialLinks["instagram"] as? String
                    let linkedin =  socialLinks["linkedin"] as? String
                    let tiktok =  socialLinks["tiktok"] as? String
                    let twitter =  socialLinks["twitter"] as? String
                    socialLink = SocialLinks(instagram: instagram,tiktok: tiktok, twitter: twitter, linkedin: linkedin)
                }
                let nationality = profileData["nationality"] as? String
                let tags = profileData["interestTags"] as? String
                let questions = profileData["other_question_answer"] as? [String: Any]
                let image = profileData["image"] as? String
                let verificationStatus = profileData["verification_status"] as? String
                let profileVerificationStatus = profileData["profile_verification_status"] as? String
                UserDefaults.standard.set(profileData["is_admin"] as? Int ?? 0, forKey: "ifUserAdmin")
                let profile = UserProfileResponse(id: id,
                                                  fullName: fullName,
                                                  email: email,
                                                  gender: gender,
                                                  ethnicity: ethnicity,
                                                  currentlyDo: currentlyDo,
                                                  about: about,
                                                  socialLinks: socialLink,
                                                  nationality: nationality,
                                                  userInterestTags: nil,
                                                  interestTags: tags,
                                                  image: image,
                                                  verificationStatus: verificationStatus,
                                                  profileVerificationStatus: profileVerificationStatus,
                                                  isAdmin: profileData["is_admin"] as? Int)
                
                self.profile = profile
            }
            .store(in: &cancellables)

    }
    
//    @objc func messageReciever() {
//        badgeCount += 1
//    }
}

struct UpdateTokenResponse: Codable {
    var statusCode: Int?
    var status: String?
    var message: String?
    var error: String?
}
