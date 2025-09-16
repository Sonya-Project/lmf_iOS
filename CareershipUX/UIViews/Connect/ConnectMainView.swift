//
//  ConnectMainView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 20/09/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ConnectMainView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    
    @StateObject var viewModel = ConnectMainViewModel()
    @State var xOffset: CGFloat = 0.0
    @State var connectionsButtonTapped: Bool = false
    @State var topNavImage: String = "Connections"
    
    var body: some View {
        VStack {
            topView
            if connectionsButtonTapped {
                ConnectionsView(connectedUsers: viewModel.connectedUsers)
            } else {
                if viewModel.connectUsers.count ==  0  && viewModel.isConnectedUserLoaded {
                    Spacer()
                    Text("Oops! Looks like there aren’t any people nearby you")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,24)
                    Spacer()
                } else if viewModel.connectUsers.count ==  0 {
                    Spacer()
                } else {
                    ZStack {
                        ForEach(viewModel.connectUsers) { connect in
                            ConnectCardView(connect: connect)
                                .rotationEffect(.degrees(Double((viewModel.xOffsets[connect.userId ?? 0] ?? 0) / 30)))
                                .offset(x:(viewModel.xOffsets[connect.userId ?? 0] ?? 0),y:0)
                                .padding(.horizontal,24)
                                .gesture(DragGesture().onChanged({ value in
                                    let translation = value.translation.width
                                    print(translation)
                                    withAnimation(.easeInOut(duration: 0.5)) {
                                        viewModel.xOffsets[connect.userId ?? 0] = translation
                                    }
                                }).onEnded({ value in
                                    print("Ended",value)
                                    let translation = value.translation.width
                                    withAnimation(.easeInOut(duration: 0.5)) {
                                        if translation > 0  && translation <= (UIScreen.main.bounds.width / 2) {
                                            viewModel.xOffsets[connect.userId ?? 0] = 0.0
                                        } else if translation > (UIScreen.main.bounds.width / 2) {
                                            saveConnect(id: connect.userId ?? 0)
                                        } else if translation < 0 && translation > -(UIScreen.main.bounds.width / 2) {
                                            viewModel.xOffsets[connect.userId ?? 0] = 0.0
                                        } else if translation < -(UIScreen.main.bounds.width / 2) {
                                            maybeLater(id: connect.userId ?? 0)
                                        } else {
                                            viewModel.xOffsets[connect.userId ?? 0] = 0.0
                                        }
                                        if viewModel.connectUsers.count == 2 {
                                            self.viewModel.getConnets(latitude: viewModel.lat, longitude: viewModel.lon)
                                        }
                                    }
                                }))
                        }
                    }
                    bottomView
                        .padding(.bottom,16)
                }

            }
            
        }.background(
            ThemeColor.background
                .ignoresSafeArea()
        )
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
            viewModel.startGettingUserLocation()
        }
    }
    
    func maybeLater(id: Int) {
        withAnimation(.easeInOut(duration: 0.5)) {
            viewModel.xOffsets[id] = -600
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                viewModel.removeConnect()
            }
        }
    }
    
    func saveConnect(id: Int) {
        withAnimation(.easeInOut(duration: 0.5)) {
            viewModel.xOffsets[id] = 600
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                viewModel.removeConnect()
                viewModel.connectUser(id: id)
            }
        }
    }
    
    var topView: some View {
        HStack {
            NavigationProfilePicView()
                .environmentObject(profile)
            Spacer()
            
            Text(connectionsButtonTapped ? "Connections" : "Build Your Network")
                .font(.custom(CustomFontInter.Bold, size: 22))
                .lineLimit(1)
                .minimumScaleFactor(0.5)
            
            Spacer()
            Button {
                connectionsButtonTapped.toggle()
                if connectionsButtonTapped {
                    topNavImage = "Connection"
                    viewModel.getConnectedAllConnections()
                } else {
                    topNavImage = "Connections"
                }
            } label: {
                Image(topNavImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(5)
                    .foregroundColor(ThemeColor.blue)
                    .frame(width: 40,height: 40)
                
            }
        }
        .padding(.horizontal,24)
    }
    
    var bottomView: some View {
        HStack(spacing: 10) {
            Button {
                guard viewModel.connectUsers.count != 0 else {return}
                let user = viewModel.connectUsers.last
                maybeLater(id: user?.userId ?? 0)
            } label: {
                Text("Maybe Later")
            }
            .buttonStyle(SecondryButton())
            Spacer()
            
            Button {
                guard viewModel.connectUsers.count != 0 else {return}
                let user = viewModel.connectUsers.last
                saveConnect(id: user?.userId ?? 0)
            } label: {
                Text("Connect")
            }
            .buttonStyle(PrimaryButton())
        }
        .padding(.horizontal,24)
    }
}

struct ConnectMainView_Previews: PreviewProvider {
    static var previews: some View {
        TabBarView()
    }
}

struct ConnectCardView: View {
    
    var connect: ConnectUser
    
    @State var xOffset: CGFloat = .zero
    
    var body: some View {
        ZStack {
            GeometryReader { proxy in
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(connect.image ?? "")")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    Color.gray
                        .cornerRadius(20, corners: [.topLeft,.topRight,.bottomLeft,.bottomRight])
                }
                .frame(width: proxy.size.width,height: proxy.size.height,alignment: .center)
            }
            
            LinearGradient(colors: [Color.black.opacity(0.0),Color.black.opacity(0.1),Color.black.opacity(0.3),
                                    Color.black.opacity(0.4),
                                    Color.black.opacity(0.7),
                                    Color.black.opacity(0.9)], startPoint: .top, endPoint: .bottom)
            
            
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    NavigationLink {
                        ProfileView(id: connect.userId ?? 0,canEdit: false,canConnected: true)
                    } label: {
                        Text("View Full Profile")
                            .font(.custom(CustomFontInter.Bold, size: 12))
                            .foregroundColor(ThemeColor.blue)
                            .padding(.horizontal,14)
                            .padding(.vertical,7)
                            .background(
                                Capsule()
                                    .fill(Color.white)
                                    .overlay(content: {
                                        Capsule()
                                            .stroke(ThemeColor.blue)
                                    })
                            )
                            .padding(.top,20)
                            .padding(.trailing,20)
                    }
                }
                Spacer()
                VStack(spacing: 10) {
                    HStack {
                        Text(connect.fullName ?? "-")
                            .font(.custom(CustomFontInter.Bold, size: 24))
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.horizontal,20)
                    
                    VStack(alignment: .leading,spacing: 5) {
                        HStack {
                            Image("Location")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 14)
                                .foregroundStyle(ThemeColor.blue)
                            Text(connect.nationality ?? "-")
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal,20)
                        
                        HStack {
                            Image("Job")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 14)
                            Text(connect.currentlyDo ?? "-")
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal,20)
                        
                        ScrollView(.horizontal,showsIndicators: false) {
                            HStack {
                                ForEach(connect.tags,id:\.self) { interest in
                                    Text(interest)
                                        .font(.custom(CustomFontInter.Medium, size: 12))
                                        .foregroundColor(.white)
                                        .padding(.horizontal,14)
                                        .padding(.vertical,7)
                                        .background(Capsule().fill(ThemeColor.blue))
                                }
                            }
                            .padding(.horizontal,20)
                        }
                        .padding(.top,7)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom,24)
                    }
                }
            }
            
        }
        .cornerRadius(20, corners: .allCorners)
//        .background {
//            RoundedRectangle(cornerRadius: 20)
//                .shadow(color: .gray,radius: 6,x: 0,y: 0)
//        }
    }
}
