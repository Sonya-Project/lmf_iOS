//
//  ChatViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 09/10/2023.
//

import Foundation
import Combine
import UIKit

class ChatViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var messageText: String = ""
    @Published var messages:[ChatMessageResponseModel] = []
    private var toUserID: Int
    
    init(_ id: Int) {
        self.toUserID = id
        
        NotificationCenter.default.addObserver(self, selector: #selector(receiveMessages(_:)), name: Notification.Name("RecieveMessage"), object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(sendMessage(_:)), name: Notification.Name("SendMessage"), object: nil)
    }
    deinit {
        NotificationCenter.default.removeObserver(Notification.Name("SendMessage"))
        NotificationCenter.default.removeObserver(Notification.Name("RecieveMessage"))
    }
    
    func getMessages(id: Int) {
        isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .getLatestMessage, parameters: ["requested_user_id":"\(id)"], type: ChatsResponseModel.self)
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
                self.messages = (model.data?.messages ?? []).reversed()
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func uploadImage(image: UIImage,to: Int,from: Int) {
        self.isLoading = true
        let parameter: [String: Any] = ["to_user_id":to]
        NetworkManager.shared.postImage(endpoint: .chatUploadFile, image: image,name: "document", parameters: parameter, type: ChatDocumentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                print(error)
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                if let file = model.data?.fileName {
                    SocketIOManager.sharedInstance.sendMessage(message: file, to: to, from: from,type: "document")
                }
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func sendMessage(text: String,to: Int,from: Int) {
        SocketIOManager.sharedInstance.sendMessage(message: text, to: to, from: from)
    }
    
    @objc func receiveMessages(_ sender: NSNotification) {
        if let model = sender.object as? ChatMessageResponseModel {
            if (model.from ?? -1) == toUserID {
                self.messages.append(model)
            }
        }
    }
    
    @objc func sendMessage(_ sender: NSNotification) {
        if let model = sender.object as? ChatMessageResponseModel {
            self.messages.append(model)
        }
    }
}

struct ChatDocumentResponseModel:Codable {
    var statusCode: Int?
    var data: ChatDocumentDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct ChatDocumentDataResponseModel:Codable {
    var fileName: String?
    enum CodingKeys: String, CodingKey {
        case fileName = "file_name"
    }
}

struct ChatsResponseModel:Codable {
    var statusCode: Int?
    var data: ChatsDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}


struct ChatsDataResponseModel:Codable {
    var messages: [ChatMessageResponseModel]?
    var pagination: Pagination?
}

struct ChatMessageResponseModel: Codable {
    var id: Int?
    var message: String?
    var from: Int?
    var to: Int?
    var time: String?
    var type: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case message
        case from = "from_user_id"
        case to = "to_user_id"
        case time = "created_at"
        case type
    }
}
