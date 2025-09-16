//
//  CommunityViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 21/11/2023.
//

import Foundation
import Combine

class CommunityViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    @Published var list: [CommunityModel] = []
    @Published var pagination: Pagination?
    
    func getCommunityList(parameter: [String: String] = [:]) {
        self.isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .getCommunity, parameters: parameter, type: CommunityResponseModel.self).sink { completion in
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
                self.list = model.data?.users ?? []
                self.pagination = model.data?.pagination
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func connectUser(id: Int) {
        self.isLoading = true
        let requestModel = SendConnectRequest(userID: id)
        NetworkManager.shared.postDataWithAuth(endpoint: .sendConnectRequest, params: convertModelToData(val: requestModel) ??  Data(), type: InterestBaseConnectModel.self).sink { completion in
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
                self.getCommunityList()
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
        
    }
}

struct CommunityResponseModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    var data: CommunityDataModel?
}

struct CommunityDataModel: Codable {
    var users: [CommunityModel]?
    var pagination: Pagination?
}

struct CommunityModel: Codable, Hashable, Identifiable {
    var id: Int?
    var full_name: String?
    var currently_do: String?
    var image: String?
    var userToConnectRequest: CommunityUserRequest?
}

struct CommunityUserRequest: Codable, Hashable, Identifiable {
    var from_user_id: Int?
    var id: Int?
    var status: String?
}
