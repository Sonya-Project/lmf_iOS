//
//  MentorshipViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 11/11/2023.
//

import Foundation
import Combine
import SwiftUI

class MentorshipViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    @Published var menteeRequestList: [MenteeRequest] = []
    @Published var id:Int = -1
    @Published var requestMessage: String = ""
    @Published var requestOffset: CGFloat = 0.0
    @Published var requestLastOffset: CGFloat = 0.0
    @Published var menteeDetail: ViewMyMenteeDetailModel?
    
    func getCurrentMenteeRequest() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getMenteeRequests, params: "", type:MenteeRequestData.self)
            .receive(on: RunLoop.main)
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
                    self?.menteeRequestList = model.data?.data ?? []
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func acceptRejectMenteeRequest(_ status: String){
        self.isLoading = true
        var paramDoc: [String: String] = ["id":"\(self.id)","status":status]
        NetworkManager.shared.postDataWithAuth(endpoint: .updateMenteeConnectRequests, params:convertModelToData(val:paramDoc) ?? Data(), type: MenteeConnectResponseData.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                self.isLoading = false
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
                if (model.statusCode ?? 0) == 200 {
                    self?.id = -1
                    self?.requestMessage = ""
                    withAnimation {
                        self?.requestOffset = 0.0
                        self?.requestLastOffset = 0.0
                    }
                
                } else {
                    self?.id = -1
                    self?.requestMessage = ""
                    withAnimation {
                        self?.requestOffset = 0.0
                        self?.requestLastOffset = 0.0
                    }
                    self?.isFailed = true
                    self?.errorMessage = model.message ?? ""
                    self?.requestMessage = ""
                }
            }
            .store(in: &cancellables)

    }
    
    func viewMyMentee() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewMyMentee, params: "", type:ViewMyMenteeResponseModel.self)
            .receive(on: RunLoop.main)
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
                    self?.menteeDetail = model.data?.menteeDetails
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
}


struct ViewMyMenteeResponseModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: ViewMyMenteeDataModel?
}

struct ViewMyMenteeDataModel: Encodable,Decodable,Hashable {
    var menteeDetails: ViewMyMenteeDetailModel?
}

struct ViewMyMenteeDetailModel: Encodable,Decodable,Hashable {
    var user:ViewMyMenteeUserModel?
    var mentee_connect_requests: [ViewMyMentorMentorMenteeConnectRequestModel]?
}

struct ViewMyMenteeUserModel: Encodable,Decodable,Hashable {
    var id: Int?
    var full_name: String?
    var image: String?
}
