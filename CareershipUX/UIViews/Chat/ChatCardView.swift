//
//  ChatCardView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI
import Combine

struct ChatCardView: View {
    var model: ChatMessagesDataResponse
    @StateObject var viewModel: ChatCardViewModel = ChatCardViewModel()
    var body: some View {
        VStack {
            HStack {
                let url = model.participantsToUsers != nil ? model.participantsToUsers?.image ?? "" : model.participantsFromUsers?.image ?? ""
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(url)")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.white)
                        .frame(width: 60,height: 60)
                    
                }
                .scaledToFill()
                .frame(width: 60,height: 60)
                .clipShape(Circle())
                
                
                
                VStack(alignment: .leading,spacing: 6) {
                    Text(model.participantsToUsers != nil ? model.participantsToUsers?.fullName ?? "" : model.participantsFromUsers?.fullName ?? "")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .foregroundStyle(.black)
                        .lineLimit(1)
                    HStack {
                        if (model.lastMessage?.type ?? "") == "text" {
                            Text(model.lastMessage?.message ?? "")
                                .font(.custom((model.unreadMessages ?? 0) > 0 ? CustomFontInter.Bold : CustomFontInter.Regular, size: 12))
                                .multilineTextAlignment(.leading)
                                .foregroundStyle(.black)
                                .lineLimit(2)
                        } else {
                            HStack {
                                Image(systemName: "camera.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 14,height: 14)
                                    .foregroundColor(ThemeColor.unSelectedGray)
                                
                                Text("photo")
                                    .font(.custom((model.unreadMessages ?? 0) > 0 ? CustomFontInter.Bold : CustomFontInter.Regular, size: 12))
                                    .foregroundStyle(.black)
                            }
                        }
                        Spacer()
                    }
                }
                
                VStack(alignment: .trailing) {
                    Button {
                        viewModel.deleteMsg(ids: [model.id ?? 0])
                        DispatchQueue.main.async {
                            NotificationCenter.default.post(name: .dismissComments, object: nil)
                        }
                    } label: {
                        HStack(spacing: 18) {
                            Image("Bin")
                                .resizable()
                                .frame(width: 20,height: 20)
                                .foregroundStyle(ThemeColor.pink)
                        }
                        .padding(.vertical,10)
                    }
                    .padding(.horizontal,10)
                    Spacer()
                    if (model.unreadMessages ?? 0) > 0 {
                        Text("\(model.unreadMessages ?? 0)")
                            .font(.custom(CustomFontInter.Bold, size: 12))
                            .foregroundStyle(.white)
                            .frame(width: 25,height: 25)
                            .background(Circle().fill(ThemeColor.pink))
                    }
                    Text(model.lastMessage?.updatedAt?.formatSenderMessageTime(fromFormat: "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'") ?? "-")
                        .font(.custom((model.unreadMessages ?? 0) > 0 ? CustomFontInter.Bold : CustomFontInter.Regular, size: 12))
                        .foregroundStyle(.black)
                }
            }
            Divider()
                .overlay(ThemeColor.lightBlue)
        }
        .frame(height: 80)
        .background(.clear)
    }
}

#Preview {
    ChatCardView(model: ChatMessagesDataResponse())
}



class ChatCardViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
  
    
    func deleteMsg(ids: [Int]) {
        let parameter: [String: Any] = ["chat_ids":"\(ids.map { String($0) }.joined(separator: ","))"]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        
        NetworkManager.shared.postDataWithAuth(endpoint: .deleteChatThread, params: requestData, type: DeleteCommentResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
              print("")
            case .failure(let error):
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                DispatchQueue.main.async {
                    NotificationCenter.default.post(name: .refreshChatViewForDelMsg, object: nil)
                }
            } else {
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
}
