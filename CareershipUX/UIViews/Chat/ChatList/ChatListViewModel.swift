//
//  ChatListViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 15/10/2023.
//

import Foundation
import Combine

class ChatListViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var messages: [ChatMessagesDataResponse] = []
    @Published var pagination: Pagination?
    
    func loadChats() {
        isLoading = true
        getChats(1)
    }
    
    func loadMoreChats() {
        var page: Int = 1
        
        if let currentPage = self.pagination?.page {
            page = (self.pagination?.page ?? 1) + 1
        }
    }
    
    func addRefreshChatObserver() {
        NotificationCenter.default.addObserver(self, selector: #selector(refreshChatList), name: Notification.Name("LoadChatList"), object: nil)
    }
    
    func removeRefreshChatObserver() {
        NotificationCenter.default.removeObserver(self, name: Notification.Name("LoadChatList"), object: nil)
    }
    
    func getChats(_ page: Int) {
        NetworkManager.shared.getDataWithQuery(endpoint: .chatHomePage, parameters: ["page": "\(page)"], type: ChatsListResponseModel.self)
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
                self.messages = model.data?.messages ?? []
                self.pagination = model.data?.pagination
            } else {
                self.isFailed = true
               // self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    @objc func refreshChatList() {
        let page = self.pagination?.page ?? 1
        getChats(page)
    }
    
}

struct ChatsListResponseModel:Codable {
    var statusCode: Int?
    var data: ChatListDataModel?
    var status: String?
    var message: String?
    var error: String?
}

struct ChatListDataModel: Codable {
    var messages: [ChatMessagesDataResponse]?
    var pagination: Pagination?
}

struct ChatMessagesDataResponse: Codable, Identifiable, Hashable {
    var id: Int?
    var fromUserId: Int?
    var toUserId: Int?
    var participantsToUsers: MessageSender?
    var participantsFromUsers: MessageSender?
    var unreadMessages: Int?
    var lastMessage: LastMessage?
    var createdAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case fromUserId = "from_user_id"
        case toUserId = "to_user_id"
        case participantsToUsers = "participantsToUsers"
        case participantsFromUsers = "participantsFromUsers"
        case unreadMessages = "unread_messages"
        case lastMessage = "last_message"
        case createdAt = "created_at"
    }
}

struct MessageSender: Codable, Identifiable, Hashable {
    var id: Int?
    var fullName: String?
    var image: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case fullName = "full_name"
        case image
    }
}

struct LastMessage: Codable, Identifiable, Hashable {
    var id: Int?
    var type: String?
    var message: String?
    var updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case type
        case message
        case updatedAt = "updated_at"
    }
}
