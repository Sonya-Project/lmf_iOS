//
//  TabBarView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/09/2023.
//

import SwiftUI

@MainActor
enum Tab: String, CaseIterable {
    case explore = "Explore"
    case chat = "Chat"
    case connect = "Connect"
    case mentorship = "Mentorship"
    case settings = "Settings"
}

@MainActor
struct TabBarView: View {
    @State private var isScreenLoaded: Bool = false
    @ObservedObject var viewModel = TabBarViewModel()
    
    init(){
        viewModel.selectedTab = .connect
        UITabBar.appearance().isHidden = true
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                TabView(selection: $viewModel.selectedTab) {
                    ExploreView()
                        .environmentObject(viewModel)
                        .tag(Tab.explore)
                    ChatListView()
                        .environmentObject(viewModel)
                        .tag(Tab.chat)
                    ConnectMainView()
                        .environmentObject(viewModel)
                        .tag(Tab.connect)
                    MentorshipMainView()
                        .environmentObject(viewModel)
                        .tag(Tab.mentorship)
                    SettingView()
                        .environmentObject(viewModel)
                        .tag(Tab.settings)
                }
                .onChange(of: viewModel.selectedTab) { newValue in
                    if newValue == .chat {
                        self.viewModel.badgeCount = 0
                    }
                }
                CustomTabBar(selectedTab: $viewModel.selectedTab,badge: $viewModel.badgeCount)
            }
            if viewModel.isUserNotVerified {
                userNotVerifiedAlert
            }
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
        .overlay{
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.isFailed) {
        } message: {
            Text(viewModel.errorMessage)
        }
        .onAppear {
            viewModel.getProfile()
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("NotificationTapped"))) { _ in
            viewModel.selectedTab = .chat
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("RecieveMessage"))) { notification in
            if viewModel.selectedTab != .chat {
                viewModel.badgeCount += 1
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("Logout"))) { notification in
            viewModel.selectedTab = .connect
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("LoginUser"))) { notification in
            viewModel.getProfile()
        }
        
    }
    
    var userNotVerifiedAlert: some View {
        ZStack {
            Color.black.opacity(0.8)
                .ignoresSafeArea()
            
            
            VStack(spacing: 10) {
                Text("Error")
                    .fontWeight(.semibold)
                    .padding(.top,18)
                Text("User not verified by admin")
                    .padding(.horizontal,12)
                    .multilineTextAlignment(.center)
                Spacer()
            }
            .frame(width: 240)
            .frame(height: 120)
            .background(Color.white)
            
            .cornerRadius(14, corners: .allCorners)
            
        }
    }
}

struct TabBarView_Previews: PreviewProvider {
    static var previews: some View {
        TabBarView()
    }
}


