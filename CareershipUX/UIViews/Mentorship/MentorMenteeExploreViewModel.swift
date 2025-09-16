//
//  MentorMenteeExploreViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/11/2023.
//

import Foundation
import Combine

class MentorMenteeExploreViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var recentlyJoined: [RecentlyJoinedUser] = []
    @Published var quotes: [Quote] = []
    @Published var resources: [MentorshipResourcesModel] = []
    @Published var interestBaseCourseList: [CourseObj] = []
    @Published var events: [UpcomingEvent] = []
    @Published var isActiveForCourseDetail: Bool = false
    
    func setDetailPageActive(){
        self.isActiveForCourseDetail = true
    }
    
    func setDetailPageInActive(){
        self.isActiveForCourseDetail = false
    }
    
    func getExploreData() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .mentorShipHomeApi, params: nil, type: MentorshipExploreModel.self)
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
                self.quotes = model.data?.quotes ?? []
                self.resources = model.data?.resources ?? []
                self.interestBaseCourseList = model.data?.interestBaseCourseList ?? []
                self.events = model.data?.upcomingEvents ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
}

struct MentorshipExploreModel: Encodable, Decodable, Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: MentorshipExploreDataModel?
    let error: JSONNull?
}

struct MentorshipExploreDataModel: Encodable, Decodable, Hashable {
    let interestBaseCourseList: [CourseObj]?
    let upcomingEvents: [UpcomingEvent]?
    let resources: [MentorshipResourcesModel]?
    let quotes: [Quote]?
}

struct MentorshipResourcesModel: Encodable, Decodable, Hashable {
    var id: Int?
    var title: String?
    var resourcesAttachments: [ResourcesModel]?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case resourcesAttachments = "resources_attachments"
    }
}

struct ResourcesModel: Encodable, Decodable, Hashable {
    var id: Int?
    var image: String?
    enum CodingKeys: String, CodingKey {
        case id
        case image = "attachment"
    }
}

