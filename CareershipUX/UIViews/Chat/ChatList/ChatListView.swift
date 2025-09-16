//
//  ChatListView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ChatListView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject var viewModel: ChatListViewModel = ChatListViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topNav
                ScrollView {
                    LazyVStack {
                        ForEach(self.viewModel.messages,id:\.self) { message in
                            NavigationLink {
                                
                                if message.participantsToUsers != nil {
                                    ChatView(id: message.participantsToUsers?.id ?? -1,
                                             senderImage: message.participantsToUsers?.image ?? "",
                                             name: message.participantsToUsers?.fullName ?? "")
                                        .environmentObject(profile)
                                } else {
                                    ChatView(id: message.participantsFromUsers?.id ?? -1,
                                             senderImage: message.participantsFromUsers?.image ?? "",
                                             name: message.participantsFromUsers?.fullName ?? "")
                                        .environmentObject(profile)
                                }

                            } label:{
                                ChatCardView(model: message)
//                                    .onAppear {
//                                        if (message.id ?? -1) == (viewModel.messages.last?.id ?? -1) {
//                                            //self.viewModel.loadMoreChats()
//                                        }
//                                    }
                            }
                        }
                    }
                    .padding(24)
                }
            }
            .overlay {
                if self.viewModel.messages.isEmpty {
                    Text("No chat found")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,24)
                }
            }
        }
        .overlay{
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert(isPresented: $viewModel.isFailed) {
            Alert(
                title: Text("Error"),
                message: Text("\(viewModel.errorMessage)")
            )
        }
        .onAppear {
            SocketIOManager.sharedInstance.joinRoom(id: profile.profile?.id ?? -1)
            viewModel.addRefreshChatObserver()
            viewModel.loadChats()
        }
        .onDisappear {
            //SocketIOManager.sharedInstance.leaveRoom(id: profile.profile?.id ?? -1)
            viewModel.removeRefreshChatObserver()
        }
        .onReceive(NotificationCenter.default.publisher(for: .refreshChatViewForDelMsg)) { _ in
            SocketIOManager.sharedInstance.joinRoom(id: profile.profile?.id ?? -1)
            viewModel.addRefreshChatObserver()
            viewModel.loadChats()
        }
    }
    
    var topNav: some View {
        ZStack {
            Text("Chats")
                .font(.custom(CustomFontInter.Bold, size: 22))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 40)
        .overlay(alignment: .leading) {
            NavigationProfilePicView()
                .environmentObject(profile)
        }
        .padding(.horizontal,24)
    }
}

#Preview {
    ChatListView()
}
