//
//  ExploreListingViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import Foundation
import Combine

class ExploreListingViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var recentlyJoined: [RecentlyJoinedUser] = []
    @Published var blogs: [Blog] = []
    @Published var podcasts: [Podcast] = []
    @Published var events: [UpcomingEvent] = []
    
    @Published var resources: [MentorshipResourcesModel] = []
    @Published var interestBaseCourseList: [CourseObj] = []
    @Published var mentorEvents: [UpcomingEvent] = []
    
    func viewAllRecentlyJoinedUser() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getHomeData, params: nil, type: HomeList.self)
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
                self.recentlyJoined = model.data?.recentlyJoinedUser ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func viewAllBlogs() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewAllBlogs, params: nil, type: BlogListingModelResponse.self)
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
                self.blogs = model.data?.blogs ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    
    func viewAllPodcasts() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewAllPodcasts, params: nil, type: PodcastListingModelResponse.self)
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
                self.podcasts = model.data?.podcasts ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func viewAllResources() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewResources, params: nil, type: ResourcesListingModelResponse.self)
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
                self.resources = model.data?.resources ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func interestBaseCourse() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .allCoursesIntrst, params: nil, type: InterestBaseCourseListingModelResponse.self)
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
                self.interestBaseCourseList = model.data?.interestBaseCourseList ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func mentorEventsList() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewAllBlogs, params: nil, type: MentorEventListingModelResponse.self)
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
                self.events = model.data?.events ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }

    
}

struct BlogListingModelResponse: Codable {
    var statusCode: Int?
    var data: BlogListingDataModelResponse?
    var status: String?
    var message: String?
    var error: String?
}

struct BlogListingDataModelResponse: Codable {
    var blogs: [Blog]?
    var pagination: Pagination?
}

struct PodcastListingModelResponse: Codable {
    var statusCode: Int?
    var data: PodcastListingDataModelResponse?
    var status: String?
    var message: String?
    var error: String?
}

struct PodcastListingDataModelResponse: Codable {
    var podcasts: [Podcast]?
    var pagination: Pagination?
}


struct ResourcesListingModelResponse: Codable {
    var statusCode: Int?
    var data: ResourcesListingDataModelResponse?
    var status: String?
    var message: String?
    var error: String?
}

struct ResourcesListingDataModelResponse: Codable {
    var resources: [MentorshipResourcesModel]?
    var pagination: Pagination?
}

struct InterestBaseCourseListingModelResponse: Codable {
    var statusCode: Int?
    var data: InterestBaseCourseDataModelResponse?
    var status: String?
    var message: String?
    var error: String?
}

struct InterestBaseCourseDataModelResponse: Codable {
    var interestBaseCourseList: [CourseObj]?
    var pagination: Pagination?
}

struct MentorEventListingModelResponse: Codable {
    var statusCode: Int?
    var data: MentorEventListingDataModelResponse?
    var status: String?
    var message: String?
    var error: String?
}

struct MentorEventListingDataModelResponse: Codable {
    var events: [UpcomingEvent]?
    var pagination: Pagination?
}
