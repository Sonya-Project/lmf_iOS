//
//  PostOnboardingViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 02/10/2023.
//

import Combine
import SwiftUI
import Alamofire

class PostOnboardingViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    private var dispatchGroup: DispatchGroup?
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var totalStep: Int = 3
    @Published var currentStep: Int = 1
    
    @Published var interestTags: [InterestTag] = []
    @Published var interestTagsList: [[InterestTag]] = []
    @Published var selectedInterestTag: [InterestTag] = []
    @Published var randomPoseImage: RandomPoseDataResponseModel?
   
    @Published var ethnicities: [String] = []
    @Published var currentlyDo: [String] = []
    @Published var countries: [String] = []
    @Published var otherQuestions: [String] = []
    
    @AppStorage ("auth_token") var auth_token = ""
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
    @AppStorage("user_info") var appStorageUserInfo = Data()
    
    init() {
        getValues()
    }
    
    func getUser() -> User? {
        do {
            let model = try JSONDecoder().decode(User.self, from: appStorageUserInfo)
            return model
        } catch {
            return nil
        }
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
        
        dispatchGroup?.enter()
        getOtherQuestions()
        
        dispatchGroup?.notify(queue: .main) {
            self.isLoading = false
            if self.errorMessage != "" {
                self.isFailed = true
            }
            
        }
    }
    
    func getEthnicities() {
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"ethnicity"], type: ListOfValueResponse.self).sink { completion in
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
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"country"], type: ListOfValueResponse.self).sink { completion in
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
    
    func getOtherQuestions() {
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"other_questions"], type: ListOfValueResponse.self).sink { completion in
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
                self.otherQuestions = values.map{$0.values ?? ""}
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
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
        NetworkManager.shared.postDataWithAuth(endpoint: .addInterestTg, params: convertModelToData(val:postInterestTags.init(interest_tag_ids: parameters)) ?? Data(), type: AddInterestTagResponseModel.self).sink { completion in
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
                self.currentStep += 1
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func updateProfile(ethnicity: String, gender: String, currentlyDo: String, nationality: String) {
        isLoading = true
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
        NetworkManager.shared.putDataWithAuth(endpoint: .updateProfile, params: convertModelToData(val: PostOnboardingUpdateProfile(ethnicity: ethnicity, gender: gen, currentlyDo: currentlyDo, nationality: nationality)) ?? Data(), type: UseProfileResponseModel.self).sink { completion in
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
                self.currentStep += 1
                self.getRandomPose()
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func getRandomPose() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getRandomPose, params: nil, type: RandomPoseResponseModel.self).sink { completion in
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
                //self.currentStep += 1
                self.randomPoseImage = model.data
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func updateProfileImage(image: UIImage,completion: @escaping ((String?)->Void)) {
        self.isLoading = true
        NetworkManager.shared.postImageWithData(endpoint: .updateProfile,method: .put,image: image, parameters: [:])
            .sink { completion in
            switch completion {
            case .finished: 
                break
              
            case .failure(let error):
                print(error)
//                self.isLoading = false
//                self.isFailed = true
//                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { data in
//            guard let json = try? JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] else  { return }
//            guard let code = json["statusCode"] as? Int, code == 200 else {
//                self.isFailed = true
//                self.errorMessage = (json["message"] as? String) ?? ""
//                return
//            }
//            
//            guard let uploadProfileData = json["data"] as? [String: Any] else {return}
//            guard let user = uploadProfileData["user"] as? [String: Any] else { return }
//            
//            let image = user["image"] as? String
//            completion(image)
        }
        .store(in: &cancellables)

    }
    
    
    func uploadPoseProfileImage(image: UIImage,id: String) {
        self.isLoading = true
        let parameter: [String: Any] = ["profile_image_pose_id":id]
        NetworkManager.shared.postImage(endpoint: .poseImage, image: image, parameters: parameter, type: RandomPoseUploadedResponseModel.self).sink { completion in
            switch completion {
            case .finished:
            break
            case .failure(let error):
                print(error)
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.updateProfileImage(image: image) { _ in
                    print("")
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 10){
                    self.isLoading = false
                    self.isLoggedIn = true
                    self.isLoggedIn = true
                }
               
            } else {
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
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
        print(self.interestTags.count)
        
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
}

struct ViewInterestTagResponseModel:Codable {
    var statusCode: Int?
    var data: ViewInterestTagDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct ViewInterestTagDataResponseModel: Codable {
    var interestTags: [InterestTag]?
    var pagination: Pagination?
}

struct AddInterestTagResponseModel:Codable {
    var statusCode: Int?
    var data: AddInterestTagDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct AddInterestTagDataResponseModel: Codable {
    var added: String?
}

struct PostOnboardingUpdateProfile: Codable {
    var ethnicity: String
    var gender: String
    var currentlyDo: String
    var nationality: String
    
    enum CodingKeys: String, CodingKey {
        case ethnicity = "identify_heritage_ethnicity"
        case gender
        case currentlyDo = "currently_do"
        case nationality
    }
}


struct UseProfileResponseModel : Codable {
    let status : String?
    let statusCode : Int?
    let message : String?
    let data : UserProfileResponseData?
    let error : String?
}


struct UserProfileResponseData : Codable {
    var user: UserProfileResponse?
}

struct RandomPoseResponseModel:Codable {
    var statusCode: Int?
    var data: RandomPoseDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct RandomPoseDataResponseModel: Codable {
    var id: Int?
    var name: String?
    var url: String {
        return NetworkManager.shared.imageURL + (name ?? "")
    }
    enum CodingKeys: String, CodingKey {
        case id
        case name
    }
}

struct RandomPoseUploadedResponseModel:Codable {
    var statusCode: Int?
    var data: RandomPoseUploadedDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct RandomPoseUploadedDataResponseModel: Codable {
    var user: UserProfileResponse?
}

struct ListOfValueResponse: Codable {
    var statusCode: Int?
    var data: [ListOfValueDataResponse]?
    var status: String?
    var message: String?
    var error: String?
}

struct ListOfValueDataResponse: Codable {
    var id: Int?
    var values: String?
    var type: String?
}
