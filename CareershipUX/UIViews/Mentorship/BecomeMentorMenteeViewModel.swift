//
//  BecomeMentorMenteeViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/11/2023.
//

import Foundation
import Combine

class BecomeMentorMenteeViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var mentorRequested: Bool = false
    @Published var menteeRequested: Bool = false
    @Published var errorMessage: String = ""
    @Published var countries: [String] = []
    
    func getCountries() {
        isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .listOfValues, parameters: ["type":"country"], type: ListOfValueResponse.self)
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
                let values = model.data ?? []
                self.countries = values.map{$0.values ?? ""}
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func addMentorMenteeForm(isMentor: Bool,param:[String: String]) {
        isLoading = true
        NetworkManager.shared.postDataWithAuth(endpoint: isMentor ? .postMentorForm : .postMenteeForm, params:convertModelToData(val:param) ?? Data(), type: MentorMenteeFormModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = err.localizedDescription
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                case .finished:
                    self.isLoading = false
                case .failure(let error):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = error.localizedDescription
                    print("Error:\(error.localizedDescription)")
                }
            }
            receiveValue: { [weak self] model in
                if (model.statusCode ?? 0) == 200 {
                    if isMentor {
                        self?.mentorRequested = true
                    } else {
                        self?.menteeRequested = true
                    }
                } else {
                    self?.isFailed = true
                    self?.errorMessage = model.message ?? ""
                }
            }
            .store(in: &cancellables)

    }
    
}

struct MentorMenteeFormModel: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
}
