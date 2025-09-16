//
//  ApprovedMentorView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 30/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ApprovedMentorView: View {
    
    @StateObject var viewModel = ProfileViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                ScrollView {
                    VStack {
                        Text(viewModel.profile?.fullName ?? "")
                            .font(.custom(CustomFontInter.Bold, size: 24))
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,10)
                            .padding(.top,73)
                        
                        profileDetailStackView
                            .padding(.top, 17.5)
                            .overlay(alignment: .top) {
                                HStack {
                                    Button {
                                        
                                    } label: {
                                        Text("View Profile")
                                    }
                                    .buttonStyle(PrimaryButton(color: ThemeColor.blue,height: 35))
                                    
                                    Button {
                                        
                                    } label: {
                                        Text("Chat")
                                    }
                                    .buttonStyle(PrimaryButton(color: ThemeColor.blue,height: 35))
                                }
                                .padding(.horizontal,20)
                            }
                    }
                    .frame(maxWidth: .infinity)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(ThemeColor.lightBlue)
                    }
                    .overlay(alignment: .topTrailing){
                        Button{
                            withAnimation {
                                self.viewModel.offset = -(UIScreen.main.bounds.height - 356)
                                self.viewModel.lastOffset = self.viewModel.offset
                            }
                        } label: {
                            Image("more")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 20)
                                .frame(width: 20)
                                .foregroundStyle(ThemeColor.blue)
                                .padding(.all,10)
                        }
                    }
                    .overlay(alignment: .top){
                        profileImageView
                            .offset(y: -63.5)
                    }
                    .padding(.horizontal,24)
                    .padding(.top,63.5)
                }
            }
            
//            reportProfileView
//            requestMentorView
            
            .navigationBarBackButtonHidden(true)
            .navigationBarHidden(true)
        }
//        .overlay{
//            if viewModel.isLoading {
//                ShadowedProgressViews()
//            }
//        }
//        .alert(isPresented: $viewModel.isFailed) {
//            Alert(
//                title: Text("Error"),
//                message: Text("\(viewModel.errorMessage)")
//            )
//        }
//        .onAppear{
//        }
    }
    
    var profileImageView: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(viewModel.profile?.image ?? "")")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 63.5)
                .fill(.white)
                .frame(width: 127,height: 127)
            
        }
        .scaledToFill()
        .frame(width: 127,height: 127)
        .clipShape(Circle())
        .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
    }
    
    var profileDetailStackView: some View {
        VStack(alignment: .leading, spacing: 10) {
            aboutYouSection
                .padding(.top,20)
            programDetailView
        }
        .background(ThemeColor.lightBlue.opacity(0.26))
        .cornerRadius(12, corners: [.bottomLeft,.bottomRight])
    }
    
    var aboutYouSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Message")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            Text(viewModel.profile?.about ?? "-")
                .font(.custom(CustomFontInter.Regular, size: 15))
                .frame(maxWidth: .infinity,alignment: .leading)
        }
        .padding(.horizontal,11)
        .padding(.top,20)
    }
    
    var programDetailView: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Program Details")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            HStack {
                VStack {
                    Text("Started On")
                        .font(.custom(CustomFontInter.Medium, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    Text("Friday Sep 2023")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                }
                
                VStack {
                    Text("Ending On")
                        .font(.custom(CustomFontInter.Medium, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    Text("Friday Sep 2023")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                }
            }
            

        }
        .padding(.horizontal,11)
        .padding(.top,20)
        .padding(.bottom,30)
    }
}

#Preview {
    ApprovedMentorView()
}
