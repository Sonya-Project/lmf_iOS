//
//  SavedItemViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 22/11/2023.
//

import SwiftUI
import Combine

class SavedItemViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var blogs: [Blog] = []
    @Published var podcasts: [Podcast] = []
    
    func getAllSavedItems() {
        savedBlog()
        savedPodcast()
    }
    
    func savedBlog() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewAllFavouriteBlogs, params: nil, type: SavedBlogResponseModel.self)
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
    
    func savedPodcast() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .viewAllFavouritePodcasts, params: nil, type: SavedPodcastResponseModel.self)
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
}

struct SavedBlogResponseModel: Codable {
    var statusCode: Int?
    var status: String?
    var message: String?
    var data: SavedBlogDataModel?
}

struct SavedBlogDataModel: Codable {
    var blogs: [Blog]?
    var pagination: Pagination?
}

struct SavedPodcastResponseModel: Codable {
    var statusCode: Int?
    var status: String?
    var message: String?
    var data: SavedPodcastDataModel?
}

struct SavedPodcastDataModel: Codable {
    var podcasts: [Podcast]?
    var pagination: Pagination?
}
