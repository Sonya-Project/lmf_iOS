//
//  EditProfileViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 04/10/2023.
//

import Foundation
import Combine
import SwiftUI
import Alamofire
import SwiftyJSON

class EditProfileViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()

    @Published var profile: UserProfileResponse
    @AppStorage ("auth_token") var auth_token = ""
    @Published var interestTags: [InterestTag] = []
    @Published var interestTagsList: [[InterestTag]] = []
    @Published var selectedInterestTag: [InterestTag] = []
    @Published var openInterestTagModal: Bool = false
    @Published var openQuestionsModal: Bool = false
    @Published var isProfileUpdated: Bool = false
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var questions: [QuestionResponseModel] = []
    @Published var selectedQuestions: [QuestionResponseModel] = []
    @Published var questionsString: [String] = []
    @Published var questionsDict: [Int: String] = [:]
    @Published var otherQuestions: [String] = []
    
    @Published var interestTagOffset: CGFloat = 0.0
    @Published var interestTagLastOffset: CGFloat = 0.0
    
    @Published var otherQuestionOffset: CGFloat = 0.0
    @Published var otherQuestionLastOffset: CGFloat = 0.0
    
    
    init(profile: UserProfileResponse) {
        self.profile = profile
    }
    
    func getProfile() {
        let endpoint: Endpoint = .getProfile
        let baseURL = NetworkManager.shared.baseURL.appending(endpoint.rawValue)
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        
        NetworkManager.shared.makeRequest(request: request)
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
                self.removeAllTags()
                withAnimation {
                    self.interestTagOffset = 0.0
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
        var profileUserInterestTag: [ProfileUserInterestTag] = []
        if let interestTags = dictionay["userInterestTags"] as? [[String: Any]] {
            for interestTag in interestTags {
                let tag = interestTag["interest_tag"] as? [String: Any] ?? [:]
                let interestTag = InterestTag(id: tag["id"] as? Int,
                                              name: tag["name"] as? String,
                                              image: tag["image"] as? String,
                                              status: tag["status"] as? String,
                                              adminId: tag["admin_id"] as? Int)
                let profileTag = ProfileUserInterestTag(interestTag: interestTag)
                profileUserInterestTag.append(profileTag)
            }
        }
        let tags = dictionay["interestTags"] as? String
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
                                          userInterestTags: profileUserInterestTag,
                                          interestTags: tags,
                                          image: image,
                                          verificationStatus: verificationStatus,
                                          profileVerificationStatus: profileVerificationStatus)
        self.profile = profile
    }
    
    
    func updateProfile(parSearch:ProfileUpdateRequestModel)
    {
        
        NetworkManager.shared.putDataWithAuth(endpoint: .updateProifle,params: convertModelToData(val: parSearch)!, type: userProfielModel.self)
            .sink { completion in
               
                self.isLoading = false
                switch completion {
                case .failure(let err as ResponseError):
                    
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                case .finished:
                    
                    // self.showAlert = true
                    // self.alertTxt = "Finished with Success"
                    print("Finished")
                case .failure(let eror):
                    self.isFailed = true
                    self.errorMessage = "\(eror)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
    receiveValue: { [weak self] modelValue in
        
        let valModel = modelValue as userProfielModel
        
      
        self?.isProfileUpdated = true
        
       
    }
    .store(in: &cancellables)
    }
    
    
    func updateProfile(profile: ProfileUpdateRequestModel) {
        
        let endpoint: Endpoint = .updateProfile
        let baseURL = NetworkManager.shared.baseURL.appending(endpoint.rawValue)
        guard let url = URL(string: baseURL) else {return}
        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.addValue("multipart/form-data", forHTTPHeaderField: "Content-Type")
        request.addValue(self.auth_token, forHTTPHeaderField: "authentication")
        request.httpBody = convertModelToData2(val: profile) ?? Data()
        
        NetworkManager.shared.makeRequest(request: request).sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { data in
            guard let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else  { return }
            guard let code = json["statusCode"] as? Int, code == 200 else {
                self.isFailed = true
                self.errorMessage = (json["message"] as? String) ?? ""
                return
            }
            
            guard let profileData = json["data"] as? [String: Any] else {return}
            guard let user = profileData["user"] as? [String: Any] else { return }
            self.isLoading = false
            self.isProfileUpdated = true
        }
        .store(in: &cancellables)

    }
    
    func getInterestTags() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getInterestTg, params: nil, type: ViewInterestTagResponseModel.self).sink { completion in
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
                self.interestTags = model.data?.interestTags ?? []
                self.populateTagList()
                let heightOfTags = (self.interestTagsList.count * 52) + (self.interestTagsList.count - 1 * 10)
                let heightOfButtons = (60 * 2) + 10 + 44 + 24
                let height = 24 + 30 + 44 + 20 + heightOfTags + heightOfButtons
                for interestTag in self.interestTags {
                    for addedTag in self.profile.userInterestTags ?? [] {
                        if (interestTag.id) == (addedTag.interestTag?.id) {
                            self.addRemoveInterestTag(tag: interestTag)
                        }
                    }
                }
                withAnimation {
                    self.interestTagOffset = -CGFloat(height)
                    self.interestTagLastOffset = self.interestTagOffset
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getGeneralQuestions() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getGeneralQuestions, params: nil, type: GeneralQuestionsResponseModel.self).sink { completion in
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
                self.questions = model.data ?? []
                for question in self.selectedQuestions {
                    for (index,value) in self.questions.enumerated() {
                        if (question.id == value.id) || ((question.question ?? "") == (value.question ?? "")) {
                            self.questions[index].isSelected = true
                        }
                    }
                }
                withAnimation {
                    self.otherQuestionOffset = -CGFloat(UIScreen.main.bounds.height)
                    self.otherQuestionLastOffset = self.otherQuestionOffset
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func addInterest() {
        isLoading = true
        var parameters: [String] = []
        self.selectedInterestTag.forEach { tag in
            parameters.append("\(tag.id ?? 0)")
        }
        NetworkManager.shared.postDataWithAuth(endpoint: .updateInterestTg, params: convertModelToData(val:postInterestTags.init(interest_tag_ids: parameters)) ?? Data(), type: AddInterestTagResponseModel.self).sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.getProfile()
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func removeAllTags() {
        for tag in selectedInterestTag {
            self.addRemoveInterestTag(tag: tag)
        }
    }
    
    func addRemoveInterestTag(tag: InterestTag) {
        if selectedInterestTag.contains(where: { interestTag in
            return interestTag.id == tag.id
        }) {
            selectedInterestTag.removeAll { interestTag in
                return interestTag.id == tag.id
            }
            
            if let index = self.getIndex(tag: tag) {
                interestTagsList[index.row][index.col].isSelected = false
            }
            
        } else {
            self.selectedInterestTag.append(tag)
            if let index = self.getIndex(tag: tag) {
                interestTagsList[index.row][index.col].isSelected = true
            }
        }
    }
    
    func getIndex(tag: InterestTag) -> (row: Int,col: Int)? {
        var row: Int = 0
        for i in interestTagsList {
            var col: Int = 0
            for _ in i {
                if interestTagsList[row][col].id == tag.id {
                    return (row,col)
                }
                col += 1
            }
            row += 1
        }
        return nil
    }
    
    private func populateTagList() {
        let screenWidth = UIScreen.main.bounds.width
        let totalWidth = screenWidth - (24 * 2)
        let horizontalPadding: CGFloat = 20
        let spacing: CGFloat = 8
        let ImageWidth: CGFloat = 22
        var row: [InterestTag] = []
        var list: [[InterestTag]] = []
        var remainingwidth: CGFloat = totalWidth
        
        self.interestTags.forEach { tag in
            let nameWidth = getNameWidth(text: tag.name ?? "")
            let sizeOfEachTag = (horizontalPadding * 2) + ImageWidth + spacing + nameWidth
            if sizeOfEachTag < remainingwidth {
                row.append(tag)
                remainingwidth -= sizeOfEachTag + 20
            } else {
                list.append(row)
                row = []
                remainingwidth = totalWidth
                
                row.append(tag)
                remainingwidth -= sizeOfEachTag + 20
            }
        }
        if row.count > 0 {
            list.append(row)
        }
        self.interestTagsList = list
        
    }
    
    private func getNameWidth(text: String) -> CGFloat {
        let font = UIFont(name: CustomFontInter.Medium, size: 14)
        let fontAttributes = [NSAttributedString.Key.font: font]
        let size = (text as NSString).size(withAttributes: fontAttributes as [NSAttributedString.Key : Any])
        return size.width
    }
    
    func addRemoveSelectedQuestion(_ question: QuestionResponseModel) {
        
        if let firstIndex = self.selectedQuestions.firstIndex(where: { selectedQ in
            return (selectedQ.id == question.id) || ((selectedQ.question ?? "") == (question.question ?? ""))
        }) {
            self.selectedQuestions.remove(at: firstIndex)
            self.questionsString.remove(at: firstIndex)
            
            if let firstQuestionIndex = self.questions.firstIndex(where: { q in
                return (q.id == question.id) || ((q.question ?? "") == (question.question ?? ""))
            }) {
                self.questions[firstQuestionIndex].isSelected = false
            }
            
        } else {
            self.selectedQuestions.append(question)
            self.questionsString.append("")
            if let firstQuestionIndex = self.questions.firstIndex(where: { q in
                return (q.id == question.id) || ((q.question ?? "") == (question.question ?? ""))
            }) {
                self.questions[firstQuestionIndex].isSelected = true
            }
        }
    }
    
    func addSelectedQuestion(questions: [String: String]) {
        for (key,value) in questions {
            let question = QuestionResponseModel(question: key,isSelected: true)
            self.selectedQuestions.append(question)
            self.questionsString.append(value)
        }
    }
    
    func getAddedQuestionStringIndex(_ question: QuestionResponseModel) -> Int{
        if let firstIndex = self.selectedQuestions.firstIndex(where: {$0.id == question.id}) {
            let distance = self.selectedQuestions.distance(from: selectedQuestions.startIndex, to: firstIndex)
            return distance
        }
        return -1
    }
    
    func removeSelectedQuestion(_ question: QuestionResponseModel) {
        if let firstIndex = self.selectedQuestions.firstIndex(where: {$0.id == question.id}) {
            self.selectedQuestions.remove(at: firstIndex)
            self.questionsString.remove(at: firstIndex)
        }
        
        if let firstIndex = self.questions.firstIndex(where: {$0.id == question.id}) {
            self.questions[firstIndex].isSelected = false
        }
    }
    
    func makeUpdateRequest(name: String,gender: String,aboutYou: String,currentlyDo: String,nationality: String,instagram: String,tiktok: String,twitter: String,linkedin: String) {
        self.isLoading = true
        var gen: String = "other"
        switch gender {
        case "Male":
            gen = "male"
        case "Female":
            gen = "female"
        case "Prefer not to say":
            gen = "prefer_not_to_say"
        case "Non Binary":
            gen = "non_binary"
        default:
            gen = "other"
        }
        let social = SocialLinks(instagram: instagram, tiktok: tiktok, twitter: twitter, linkedin: linkedin)
        guard let modelData = try? JSONEncoder().encode(social) else { return }
         let socialJson = String(data: modelData, encoding: String.Encoding.utf8)
        
        
        var dict: [String: Any] = [:]
        for index in 0..<self.selectedQuestions.count {
            if let question = self.selectedQuestions[index].question {
                let ans = self.questionsString[index]
                dict[question] = ans
            }
        }
        
        if let data = try? JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted) {
            
            let questionJSONStr = String(data: data,encoding: .utf8) ?? ""
            let profile = ProfileUpdateRequestModel(fullName: name, about: aboutYou, gender: gen, currentlyDo: currentlyDo, nationality: nationality, socialLinks: socialJson ?? "", otherQuestionAnswer: questionJSONStr)
            
            self.updateProfile(parSearch: profile)
        }
    }
    
    
}

struct ProfileUpdateRequestModel: Codable {
    var fullName: String
    var about: String
    var gender: String
    var currentlyDo: String
    var nationality: String
    var socialLinks: String
    var otherQuestionAnswer: String
    
    enum CodingKeys: String, CodingKey {
        case fullName = "full_name"
        case gender
        case currentlyDo = "currently_do"
        case nationality
        case about
        case socialLinks = "social_links"
        case otherQuestionAnswer = "other_question_answer"
    }
}

struct GeneralQuestionsResponseModel: Codable {
    var statusCode: Int?
    var data: [QuestionResponseModel]?
    var status: String?
    var message: String?
    var error: String?
}

struct QuestionResponseModel: Codable,Identifiable, Hashable{
    var id: Int?
    var question: String?
    var isSelected: Bool = false
    enum CodingKeys: String, CodingKey {
        case id
        case question
    }
}
