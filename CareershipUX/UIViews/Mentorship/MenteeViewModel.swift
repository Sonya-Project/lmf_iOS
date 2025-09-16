//
//  MenteeViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/11/2023.
//

import Foundation
import Combine
import SwiftUI

class MenteeViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var mentors: [SuggestedMentorModel] = []
    @Published var mentorRequestList: [RequestedMentorModel] = []
    
    @Published var id:Int = -1
    @Published var requestMessage: String = ""
    @Published var requestOffset: CGFloat = 0.0
    @Published var requestLastOffset: CGFloat = 0.0
    
    @Published var requestOffset1: CGFloat = 0.0
    @Published var requestLastOffset1: CGFloat = 0.0
    
    @Published var myMentorProfile: ViewMyMentorMentorDataModel?
    
    func findMentor() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getSuggestedMentor, params: "", type:SuggestedMentorResponseModel.self)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(String(describing: err.statusCode)) Msg:\(String(describing: err.errorMsg))")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
        
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 {
                    self?.mentors = model.data?.data ?? []
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func viewMyMentor() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewMyMentor, params: "", type:ViewMyMentorResponseModel.self)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(String(describing: err.statusCode)) Msg:\(String(describing: err.errorMsg))")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
        
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 {
                    self?.myMentorProfile = model.data
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func getMentorRequest() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getMentorRequests, params: "", type:MentorRequestResponseModel.self)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(String(describing: err.statusCode)) Msg:\(String(describing: err.errorMsg))")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                    print(eror)
                }
            }
        
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 {
                    self?.mentorRequestList = model.data?.mentor ?? []
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func sendMentorRequest(id: Int,message: String) {
        self.isLoading = true
        let parameter = ["mentor_id":"\(id)","message": message]
        NetworkManager.shared.postDataWithAuth(endpoint: .postConnectMentor, params: convertModelToData(val: parameter) ??  Data(), type: MentorConnectData.self).sink { completion in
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
                self.requestMessage = ""
                withAnimation {
                    self.requestOffset = 0.0
                    self.requestLastOffset = 0.0
                }
            } else {
                withAnimation {
                    self.requestOffset = 0.0
                    self.requestLastOffset = 0.0
                }
                self.isFailed = true
                self.errorMessage = model.message ?? ""
                self.requestMessage = ""
            }
        }
        .store(in: &cancellables)
    }
    
    func searchMentor(search: String) {
        NetworkManager.shared.getDataWithQuery(endpoint: .searchMentor, parameters: ["search":search], type:SuggestedMentorResponseModel.self)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(String(describing: err.statusCode)) Msg:\(String(describing: err.errorMsg))")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                    print(eror)
                }
            }
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 {
                    self?.mentors = model.data?.data ?? []
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func cancelMentorRequest(id: Int) {
        self.isLoading = true
        let parameter = ["mentor_id":"\(id)"]
        NetworkManager.shared.postDataWithAuth(endpoint: .cancelMentorShipRequest, params: convertModelToData(val: parameter) ??  Data(), type: genericModel.self).sink { completion in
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
                    self.requestOffset1 = 0.0
                    self.requestLastOffset1 = 0.0
                }
            } else {
                withAnimation {
                    self.requestOffset1 = 0.0
                    self.requestLastOffset1 = 0.0
                }
                self.isFailed = true
                self.errorMessage = model.message ?? ""
                self.requestMessage = ""
            }
        }
        .store(in: &cancellables)
    }
}


struct SuggestedMentorResponseModel: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: SuggestedMentorDataModel?
    let error: JSONNull?
}

struct SuggestedMentorDataModel: Encodable,Decodable,Hashable {
    var data: [SuggestedMentorModel]?
    var pagination: Pagination?
}

struct SuggestedMentorModel: Encodable,Decodable,Hashable {
    var id: Int?
    var full_name: String?
    var image: String?
    var support: String?
    var programme: String?
    var user_id: Int?
    var mentee_connect_requests: [SuggestedMentorRequestModel]?
}

struct SuggestedMentorRequestModel: Encodable,Decodable,Hashable {
    var id: Int?
    var mentor_user_id: Int?
    var message: String?
    var status: String?
}


struct MentorRequestResponseModel: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: MentorRequestDataModel?
    let error: JSONNull?
}

struct MentorRequestDataModel: Encodable,Decodable,Hashable {
    var mentor: [RequestedMentorModel]?
    var pagination: Pagination?
}

struct RequestedMentorModel: Encodable,Decodable,Hashable {
    var id: Int?
    var message:String?
    var status:String?
    var mentor_request_form: RequestedMentorRequestFormModel?
}

struct RequestedMentorRequestFormModel: Encodable,Decodable,Hashable {
    var id: Int?
    var mentorRequestFormUser: RequestedMentorRequestFormUserModel?
}

struct RequestedMentorRequestFormUserModel: Encodable,Decodable,Hashable {
    var id: Int?
    var full_name: String?
    var image: String?
}


struct ViewMyMentorResponseModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: ViewMyMentorMentorDataModel?
}

struct ViewMyMentorMentorDataModel: Encodable,Decodable,Hashable {
    var id: Int?
    var full_name: String?
    var image: String?
    var support: String?
    var programme: String?
    var user_id: Int?
    var mentor_request_form: ViewMyMentorMentorRequestFormModel?
    var mentee_connect_requests: [ViewMyMentorMentorMenteeConnectRequestModel]?
}

struct ViewMyMentorMentorRequestFormModel: Encodable,Decodable,Hashable {
    var id: Int?
    var full_name: String?
    var image: String?
}

struct ViewMyMentorMentorMenteeConnectRequestModel: Encodable,Decodable,Hashable {
    var id: Int?
    var mentor_user_id: Int?
    var mentee_user_id: Int?
    var message: String?
    var status: String?
    var start_date: String?
    var end_date: String?
    var created_at: String?
}

extension String {
    
    func formattedDate(format: String) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        if let date = formatter.date(from: self) {
            formatter.dateFormat = format
            return formatter.string(from: date)
        }
        
        return nil
        
    }
}
