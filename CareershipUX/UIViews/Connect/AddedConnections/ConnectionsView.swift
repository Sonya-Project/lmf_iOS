//
//  ConnectionsView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 04/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ConnectionsView: View {
    var connectedUsers: [ConnectedUserModel] = []
    @EnvironmentObject var profile: TabBarViewModel
    var body: some View {
        if connectedUsers.count == 0 {
            Text("No connections found!")
                .font(.custom(CustomFontInter.Bold, size: 16))
                .multilineTextAlignment(.center)
                .padding(.horizontal,24)
                .frame(maxHeight: .infinity,alignment: .center)
        } else {
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(),spacing: 7),GridItem(.flexible(),spacing: 7)],spacing: 7){
                    ForEach(connectedUsers,id: \.self) { item in
                        NavigationLink {
                            ProfileView(id: item.connectedUsers?.id ?? -1, canEdit: false)
                        } label: {
                            ConnectionsCardView(connect: item.connectedUsers ?? ConnectedUserResponseModel())
                                .frame(maxWidth: .infinity)
                                .environmentObject(profile)
                        }
                    }
                }
                .padding(.horizontal,24)
                .padding(.bottom,24)
            }
        }
    }
}

#Preview {
    ConnectionsView()
}


struct ConnectionsCardView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    
    var connect: ConnectedUserResponseModel
    init(connect: ConnectedUserResponseModel) {
        self.connect = connect
    }
    var body: some View {
        ZStack {
            VStack(spacing: 10) {
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(connect.image ?? "")")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 92,height: 92)
                }
                .aspectRatio(contentMode: .fill)
                .frame(width: 92,height: 92)
                .clipShape(Circle())
                
                
                    
                Text(connect.full_name ?? "-")
                    .font(.custom(CustomFontInter.SemiBold, size: 16))
                    .lineLimit(1)
                    .padding(.top,4)
                    .foregroundStyle(Color.black)
                
                Text(connect.currently_do ?? "-")
                    .font(.custom(CustomFontInter.Regular, size: 12))
                    .lineLimit(2)
                    .foregroundStyle(Color.black)
                Spacer()
//                Text("3 mutual connections")
//                    .font(.custom(CustomFontInter.Regular, size: 10))
//                    .lineLimit(1)
//                    .foregroundColor(Color(uiColor: UIColor(red: 0.529, green: 0.529, blue: 0.529, alpha: 1)))
                NavigationLink {
                    ChatView(id: connect.id ?? -1,
                             senderImage: connect.image ?? "",
                             name: connect.full_name ?? "")
                    .environmentObject(profile)
                } label: {
                    HStack {
                        Image("Chat")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 14)
                        Text("Chat")
                            .font(.custom(CustomFontInter.Regular, size: 12))
                            .foregroundColor(ThemeColor.pink)
                    }
                    .frame(width: 118,height: 28)
                    .overlay {
                        Capsule().stroke(ThemeColor.pink,lineWidth: 1)
                    }
                }
            }
            .padding(.top, 21)
            .padding(.bottom,19)
            .padding(.horizontal,16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 265)
        .background(LinearGradient(colors: [
            ThemeColor.lightBlue.opacity(0.7),
            Color(uiColor:UIColor(red: 0.121, green: 0.472, blue: 1, alpha: 0))
        ], startPoint: .top, endPoint: .bottom))
        .cornerRadius(12, corners: [.allCorners])
        .overlay {
            RoundedRectangle(cornerRadius: 12).stroke(ThemeColor.lightBlue)
        }
    }
}
