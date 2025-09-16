//
//  MentorshipView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 01/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct MentorshipView: View {
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject var viewModel = MentorshipViewModel()
    @State var isExploreSelected: Bool = true
    @State var openProfile: Bool = false
    @State var isRequestSelected: Bool = false
    @State var showBottomModal: Bool = false
    @State var requestMessage: String = ""
    @State var mentorCanChat: Bool = false
    @State var isYourMenteeSelected: Bool = false
    @GestureState var gestureOffset: CGFloat = 0.0
    var isStatusApproved: Bool
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                HStack(spacing: 20) {
                    Button {
                        isExploreSelected = true
                        isRequestSelected = false
                    } label: {
                        Text("Explore")
                            .font(.custom(CustomFontInter.Bold, size: 18))
                            .foregroundStyle(isExploreSelected ? ThemeColor.blue : .black)
                    }
                    if isStatusApproved {
                        Button {
                            isExploreSelected = false
                            isYourMenteeSelected = true
                            viewModel.viewMyMentee()
                        } label: {
                            Text("Your Mentee")
                                .font(.custom(CustomFontInter.Bold, size: 18))
                                .foregroundStyle(isYourMenteeSelected ? ThemeColor.blue : .black)
                        }
                    } else {
                        Button {
                            isExploreSelected = false
                            isRequestSelected = true
                            viewModel.getCurrentMenteeRequest()
                        } label: {
                            Text("Mentorship Requests")
                                .font(.custom(CustomFontInter.Bold, size: 18))
                                .foregroundStyle(isRequestSelected ? ThemeColor.blue : .black)
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal,24)
                .padding(.top,12)
                
                if isExploreSelected {
                    MentorMenteeExploreView()
                        .environmentObject(profile)
                    
                } else {
                    if self.viewModel.menteeRequestList.count > 0 {
                        ScrollView {
                            LazyVStack {
                                ForEach(self.viewModel.menteeRequestList,id:\.self) { mentee in
                                    NavigationLink {
                                        ProfileView(id: mentee.menteeRequestForm?.userID ?? -1, canChat: (mentee.status ?? "") == "approve")
                                            .environmentObject(profile)
                                    }label: {
                                        MentorRequestCellView(isDisabled: false, requestStatus: mentee.status ?? "",
                                                              fullName: mentee.menteeRequestForm?.fullName ?? "",
                                                              requestedMessage: mentee.message ?? "",
                                                              image: "", requestButtonTapped: {
                                            self.viewModel.id = mentee.id ?? -1
                                            self.viewModel.requestMessage = mentee.message ?? ""
                                            withAnimation {
                                                self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                                self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                            }
                                        })
                                        .padding(.horizontal,21)
                                    }
                                }
                            }
                        }
                        /*
                        if #available(iOS 16.0, *) {
                            List {
                                ForEach(self.viewModel.menteeRequestList,id:\.self) { mentee in
                                    MentorRequestCellView(isDisabled: false, requestStatus: mentee.status ?? "",
                                                          fullName: mentee.menteeRequestForm?.fullName ?? "",
                                                          requestedMessage: mentee.message ?? "",
                                                          image: "", requestButtonTapped: {
                                        self.viewModel.id = mentee.id ?? -1
                                        self.viewModel.requestMessage = mentee.message ?? ""
                                        withAnimation {
                                            self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                            self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                        }
                                    })
                                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                                    .listRowSeparatorTint(ThemeColor.blue.opacity(0.26))
                                    .listRowBackground(ThemeColor.background)
                                    .onTapGesture {
                                        self.openProfile = true
                                        self.mentorCanChat = (mentee.status ?? "") == "approve"
                                        self.viewModel.id = mentee.menteeRequestForm?.userID ?? -1
                                    }
                                }
                            }
                            .listStyle(.plain)
                            .background(ThemeColor.background)
                            .scrollContentBackground(.hidden)
                            .padding(.horizontal,21)
                        } else {
                            List {
                                ForEach(self.viewModel.menteeRequestList,id:\.self) { mentee in
                                    MentorRequestCellView(isDisabled: false, requestStatus: mentee.status ?? "",
                                                          fullName: mentee.menteeRequestForm?.fullName ?? "",
                                                          requestedMessage: mentee.message ?? "",
                                                          image: "", requestButtonTapped: {
                                        self.viewModel.requestMessage = mentee.message ?? ""
                                        self.viewModel.id = mentee.menteeRequestForm?.userID ?? -1
                                        withAnimation {
                                            self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                            self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                        }
                                    })
                                    .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                                    .listRowSeparatorTint(ThemeColor.blue.opacity(0.26))
                                    .listRowBackground(ThemeColor.background)
                                    .onTapGesture {
                                        self.openProfile = true
                                        self.mentorCanChat = (mentee.status ?? "") == "approve"
                                        self.viewModel.id = mentee.id ?? -1
                                    }
                                }
                            }
                            .listStyle(.plain)
                            .background(ThemeColor.background)
                            .padding(.horizontal,21)
                        }
                         */
                    }
                    else if isYourMenteeSelected {
                        yourMenteeView
                    } 
                    else {
                        Spacer()
                        Text("Oops! No mentee request.")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,24)
                        Spacer()
                    }
                }
            }
            
            requestMentorView
            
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
    }
    
    var requestMentorView: some View {
        ZStack {
            if self.viewModel.requestOffset != 0 {
                Color.gray
                    .opacity((-self.viewModel.requestOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
                    .onTapGesture {
                        withAnimation {
                            self.viewModel.requestOffset = 0
                            self.viewModel.requestLastOffset = 0
                        }
                    }
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Message")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        Text(viewModel.requestMessage)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .padding()
                            .frame(maxWidth: .infinity)
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            viewModel.acceptRejectMenteeRequest("approve")
                        } label: {
                            Text("Decline")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            viewModel.acceptRejectMenteeRequest("approve")
                        } label: {
                            Text("Accept Request")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                .offset(y: (height) + 34)
                .offset(y: -self.viewModel.requestOffset > 0 ? -self.viewModel.requestOffset <= (height) ?  self.viewModel.requestOffset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.requestOffset = gestureOffset + self.viewModel.requestLastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.requestOffset = 0
                            UIApplication.shared.endEditing()
                        } else if y < -100 {
                            self.viewModel.requestOffset = -height
                        } else if y < 100 {
                            self.viewModel.requestOffset = -height
                        }
                        self.viewModel.requestLastOffset = self.viewModel.requestOffset
                        
                    }
                }))
            }
        }
    }
    
    var indicatorView: some View {
        Rectangle()
            .fill(ThemeColor.blue)
            .frame(height: 2)
            .clipShape(Capsule())
            .padding(.top,16)
    }
    
    var yourMenteeView: some View {
        VStack {
            ScrollView {
                VStack {
                    Text(viewModel.menteeDetail?.user?.full_name ?? "")
                        .font(.custom(CustomFontInter.Bold, size: 24))
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,10)
                        .padding(.top,73)
                    
                    profileDetailStackView
                        .padding(.top, 17.5)
                        .overlay(alignment: .top) {
                            HStack {
                                NavigationLink {
                                    ProfileView(id: self.viewModel.menteeDetail?.mentee_connect_requests?.first?.mentee_user_id ?? -1)
                                } label: {
                                    Text("View Profile")
                                }
                                .buttonStyle(PrimaryButton(color: ThemeColor.blue,height: 35))
                                
                                NavigationLink {
                                    ChatView(id: self.viewModel.menteeDetail?.mentee_connect_requests?.first?.mentor_user_id ?? -1,
                                             senderImage: self.viewModel.menteeDetail?.user?.image ?? "",
                                             name: self.viewModel.menteeDetail?.user?.full_name ?? "")
                                    .environmentObject(profile)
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
    }
    
    var profileImageView: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(self.viewModel.menteeDetail?.user?.image ?? "")")).onSuccess { image, data, cache in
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
            
            Text(self.viewModel.menteeDetail?.mentee_connect_requests?.first?.message ?? "")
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
                    Text("\(self.viewModel.menteeDetail?.mentee_connect_requests?.first?.start_date?.formattedDate(format: "E MMM yyyy") ?? "-")")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                }
                
                VStack {
                    Text("Ending On")
                        .font(.custom(CustomFontInter.Medium, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    Text("\(self.viewModel.menteeDetail?.mentee_connect_requests?.first?.end_date?.formattedDate(format: "E MMM yyyy") ?? "-")")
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
    //MentorshipView()
    MenteeView(isStatusApproved: true)
}


struct MentorRequestCellView: View {
    var isDisabled: Bool = false
    var requestStatus: String
    var fullName: String
    var requestedMessage: String
    var image: String
    var requestButtonTapped: (()->Void)
    var body: some View {
        //ZStack(alignment: .bottom) {
            HStack {
                WebImage(url: URL(string:"\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    Circle()
                        .fill(.white)
                        .frame(width: 60,height: 60)
                }
                .scaledToFill()
                .frame(width: 60,height: 60)
                .padding(.top,10)
                .padding(.bottom,10)
                .clipShape(Circle())
                
                VStack(alignment: .leading) {
                    Text(fullName)
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .lineLimit(1)
                        .foregroundStyle(Color.black)
                    
                    Text(requestedMessage)
                        .font(.custom(CustomFontInter.Medium, size: 12))
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(Color.black)
                }
                Spacer()
                Button {
                    requestButtonTapped()
                } label: {
                    Text(requestStatus == "pending" ? "View Request" : requestStatus)
                        .font(.custom(CustomFontInter.Bold, size: 12))
                        .lineLimit(1)
                        .foregroundColor(isDisabled ? ThemeColor.blue : .white)
                        .frame(minWidth: 83)
                        .padding(.vertical,8)
                        .padding(.horizontal,12)
                        .background(isDisabled ? ThemeColor.blue.opacity(0.26) : ThemeColor.blue)
                        .clipShape(Capsule())
                        
                }
            }
            .background(ThemeColor.background)
    }
}
