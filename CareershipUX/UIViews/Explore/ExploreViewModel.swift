//
//  ExploreViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import Foundation
import Combine

class ExploreViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var recentlyJoined: [RecentlyJoinedUser] = []
    @Published var blogs: [Blog] = []
    @Published var podcasts: [Podcast] = []
    @Published var blogOrConvoTItle: String = "Convo"
    @Published var quotes: [Quote] = []
    @Published var events: [UpcomingEvent] = []
    
    func getData() {
        isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .getHomeData, parameters: ["device_type":"ios"], type: HomeList.self)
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
                self.blogOrConvoTItle = model.data?.blogTitle ?? "Convo"
                self.recentlyJoined = model.data?.recentlyJoinedUser ?? []
                self.blogs = model.data?.blogs ?? []
                self.podcasts = model.data?.podCasts ?? []
                self.quotes = model.data?.quotes ?? []
                self.quotes.append(contentsOf:  model.data?.quotes ?? [])
                self.events = model.data?.upcomingEvents ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
}
