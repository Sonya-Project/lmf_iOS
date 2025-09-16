//
//  CommunityView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 19/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct CommunityView: View {
    
    @Environment (\.dismiss) var dismiss
    @State var searchText: String = ""
    @StateObject var viewModel = CommunityViewModel()
    @EnvironmentObject var profile: TabBarViewModel
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                ZStack {
                    Text("Community")
                        .font(.custom(CustomFontInter.Bold, size: 22))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 40)
                .overlay(alignment: .leading) {
                    Button {
                        dismiss()
                    } label: {
                        Image("BackArrow")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 20,height: 20)
                    }
                }
                .padding(.horizontal,24)
                
                
                searchTextFieldView
                    .padding(.horizontal,24)
                    .padding(.top,12)
                
                communityList
            }
        }
        .navigationBarBackButtonHidden()
        .onTapGesture {
            UIApplication.shared.endEditing()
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
        .task{
            viewModel.getCommunityList()
        }
    }
    
    var searchTextFieldView: some View {
        HStack(spacing: 3) {
            Image("searchmagnifier")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24,height: 24)
            
            TextField("Search community", text: $searchText)
                .font(.custom(CustomFontInter.Medium, size: 15))
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .keyboardType(.default)
                .submitLabel(.search)
                .onSubmit {
                    viewModel.getCommunityList(parameter: ["search": searchText])
                }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 54)
        .padding(.horizontal,15)
        .background(
            Capsule()
                .fill(Color.white)
        )
        .overlay {
            Capsule()
                .stroke(ThemeColor.lightBlue,lineWidth: 1)
        }
    }
    
    var communityList: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(),spacing: 10),GridItem(.flexible(),spacing: 10)],spacing: 10){
                ForEach(viewModel.list,id: \.self) { item in
                    NavigationLink {
                        ProfileView(id: item.id ?? -1, canEdit: false)
                    } label: {
                        
                        CommunityCardView(id: item.id ?? -1,
                                          image: item.image ?? "",
                                          fullName: item.full_name ?? "-",
                                          role: item.currently_do ?? "-",
                                          isUserConnected: item.userToConnectRequest?.from_user_id ?? -1 == profile.profile?.id ?? -1,
                                          onTap: {
                            viewModel.connectUser(id: item.id ?? -1)
                        }).frame(maxWidth: .infinity)
                            .environmentObject(profile)
                    }
                }
            }
            .padding(.horizontal,24)
            .padding(.bottom,24)
            
        }
        .padding(.top,20)
    }
}

#Preview {
    CommunityView()
}


struct CommunityCardView: View {
    var id: Int
    var image: String
    var fullName: String
    var role: String
    var isUserConnected: Bool
    var onTap: (()->Void)
    @EnvironmentObject var profile: TabBarViewModel

    var body: some View {
        ZStack {
            VStack(spacing: 10) {
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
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
                
                
                    
                Text(fullName)
                    .font(.custom(CustomFontInter.SemiBold, size: 16))
                    .lineLimit(1)
                    .padding(.top,4)
                    .foregroundStyle(Color.black)
                
                Text(role)
                    .font(.custom(CustomFontInter.Regular, size: 12))
                    .lineLimit(2)
                    .foregroundStyle(Color.black)
                
                if isUserConnected {
                    NavigationLink {
                        ChatView(id: self.id,
                                 senderImage: image,
                                 name: self.fullName)
                        .environmentObject(profile)
                    } label: {
                        HStack {
                            Image("Chat")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 15,height: 14)
                                .foregroundStyle(ThemeColor.pink)
                            Text("Chat")
                                .font(.custom(CustomFontInter.Medium, size: 12))
                                .foregroundColor(ThemeColor.pink)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 28)
                        .overlay {
                            Capsule().stroke(ThemeColor.pink,lineWidth: 1)
                        }
                    }
                } else {
                    Button {
                        onTap()
                    } label: {
                        
                        HStack {
                            if isUserConnected {
                                Image("Chat")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 15,height: 14)
                                    .foregroundStyle(ThemeColor.pink)
                                Text("Chat")
                                    .font(.custom(CustomFontInter.Medium, size: 12))
                                    .foregroundColor(ThemeColor.pink)
                            } else {

                            }
                            
                            Text("Connect")
                                .font(.custom(CustomFontInter.Medium, size: 12))
                                .foregroundColor(ThemeColor.pink)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 28)
                        .overlay {
                            Capsule().stroke(ThemeColor.pink,lineWidth: 1)
                        }
                    }
                    .padding(.top, 10)
                }

            }
            .padding(.top, 21)
            .padding(.bottom, 20)
            .padding(.horizontal,16)
        }
        .frame(maxWidth: .infinity)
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
