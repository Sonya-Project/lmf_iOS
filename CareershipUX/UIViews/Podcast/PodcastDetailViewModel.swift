//
//  PodcastDetailViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 21/10/2023.
//

import Foundation
import Combine

class PodcastDetailViewModel: ObservableObject {
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var podcast: Podcast?
    
    func getPodcastDetail(podcastId: Int) {
        isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .viewAllPodcasts, parameters: ["id":"\(podcastId)"], type: PodcastListingModelResponse.self)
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
                self.podcast = model.data?.podcasts?.first
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
}
