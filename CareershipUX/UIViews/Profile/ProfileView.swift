//
//  ProfileView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 27/09/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ProfileView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    @Environment (\.dismiss) var dismiss
    var canEditProfile: Bool
    var isMentorProfile: Bool
    var isRequestSent: Bool
    var canConnectUser: Bool
    var commingFromMentor: Bool
    var canChat: Bool
    @State private var openEditProfile: Bool = false
    @State private var reportUser: String = ""
    @State private var isCameraOpen: Bool = false
    @State private var capturedImage: UIImage?
    @StateObject var viewModel = ProfileViewModel()
    @GestureState var gestureOffset: CGFloat = 0.0
    var profileId: Int?
    var mentorId: Int?
    var isMyMentor:Bool
    
    init(canEdit: Bool = true,canConnectUser: Bool = false) {
        self.canEditProfile = canEdit
        self.isMentorProfile = false
        self.canConnectUser = canConnectUser
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int,canEdit: Bool,canConnected: Bool = false) {
        self.profileId = id
        self.canEditProfile = canEdit
        self.isMentorProfile = false
        self.canConnectUser = canConnected
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int,isMentor: Bool,mentorId: Int,requestSent: Bool) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = isMentor
        self.canConnectUser = false
        self.mentorId = mentorId
        self.isRequestSent = requestSent
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int, canChat: Bool) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = false
        self.canConnectUser = false
        self.isRequestSent = false
        self.commingFromMentor = true
        self.canChat = canChat
        self.isMyMentor = false
    }
    
    init(id: Int) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = false
        self.canConnectUser = false
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = true
    }
    
    
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                headerView
                ScrollView {
                    VStack {
                        Text(viewModel.profile?.fullName ?? "")
                            .font(.custom(CustomFontInter.Bold, size: 24))
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,10)
                            .padding(.top,73)
                        
                        if isMentorProfile {
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    if isMentorProfile {
                                        if viewModel.isRequestSent || self.isRequestSent {
                                            Text("Request sent")
                                                .font(.custom(CustomFontInter.Bold, size: 15))
                                                .foregroundColor(ThemeColor.pink)
                                                .frame(width: UIScreen.main.bounds.width / 2)
                                                .frame(height: 35)
                                                .background(Capsule().fill(.white))
                                                .background(Capsule().stroke(lineWidth: 2).foregroundColor(ThemeColor.pink))
                                        } else {
                                            Button {
                                                withAnimation {
                                                    self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                                    self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                                }
                                            } label: {
                                                Text("Request Mentorship")
                                            }
                                            .buttonStyle(PrimaryButton(height: 35))
                                            .frame(width: UIScreen.main.bounds.width / 2)
                                            .frame(maxWidth: .infinity)
                                        }
                                    } else {
                                        Button {
                                            dismiss()
                                        } label: {
                                            Text("Connect")
                                        }
                                        .buttonStyle(PrimaryButton(height: 35))
                                        .frame(width: UIScreen.main.bounds.width / 2)
                                        .frame(maxWidth: .infinity)
                                    }
                                }
                        } else if commingFromMentor && self.canChat{
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    NavigationLink {
                                        ChatView(id: viewModel.profile?.id ?? -1,
                                                 senderImage: viewModel.profile?.image ?? "",
                                                 name: viewModel.profile?.fullName ?? "")
                                        .environmentObject(profile)
                                    } label: {
                                        Text("Chat")
                                    }
                                    .buttonStyle(PrimaryButton(height: 35))
                                    .frame(width: UIScreen.main.bounds.width / 2)
                                    .frame(maxWidth: .infinity)
                                }
                        } else if canConnectUser {
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    if viewModel.connectedUserFound {
                                        
                                    } else {
                                        Button {
                                            viewModel.connectUser(id: self.profileId ?? -1) {
                                                self.dismiss()
                                            }
                                        } label: {
                                            Text("Connect")
                                        }
                                        .buttonStyle(PrimaryButton(height: 35))
                                        .frame(width: UIScreen.main.bounds.width / 2)
                                        .frame(maxWidth: .infinity)
                                    }
                                }
                        } else {
                            profileDetailStackView
                        }
                        
                    }
                    .frame(maxWidth: .infinity)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(ThemeColor.lightBlue)
                    }
                    .overlay(alignment: .topTrailing){
                        if isMentorProfile {
                            Text("Mentor")
                                .font(.custom(CustomFontInter.Bold, size: 12))
                                .foregroundStyle(ThemeColor.pink)
                                .padding(.horizontal,16)
                                .padding(.vertical,8)
                                .background(Color(uiColor: UIColor(red: 0.837, green: 0.837, blue: 0.837, alpha: 0.28)))
                                .clipShape(Capsule())
                                .padding(10)
                        }
                    }
                    .overlay(alignment: .top){
                        if canEditProfile {
                            profileImageButtonView
                                .offset(y: -63.5)
                        } else {
                            profileImageView
                                .offset(y: -63.5)
                        }
                    }
                    .padding(.horizontal,24)
                    .padding(.top,63.5)
                }
            }
            
            reportProfileView
            requestMentorView
            
            .navigationBarBackButtonHidden(true)
            .navigationBarHidden(true)
        }
        .fullScreenCover(isPresented: $isCameraOpen, onDismiss: dismissImagePicker) {
            ImagePicker(image: self.$capturedImage)
//            ImagePickerView(sourceType: .camera) { image in
//                self.capturedImage = image
//            }
        }
        
        .fullScreenCover(isPresented: $openEditProfile, onDismiss: didDismiss) {
            if viewModel.profile != nil {
                EditProfileView(profile: viewModel.profile!,questions: self.viewModel.otherQuestionAnswer,ethnicities: viewModel.ethnicities,currentlyDo: viewModel.currentlyDo, countries: viewModel.countries)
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
        .onAppear{
            viewModel.getConnectedAllConnections(id: self.profileId ?? 0)
            if let id = self.profileId {
                if isMentorProfile || isMyMentor{
                    viewModel.getMentorMenteeProfile(id: id)
                } else {
                    viewModel.getProfile(id: id)
                }
            } else {
                viewModel.getValues()
                viewModel.getProfile()
            }
        }
    }
    
    var headerView: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
                    .foregroundStyle(ThemeColor.blue)
            }
            
            Spacer()
            if canEditProfile {
                Button {
                    openEditProfile.toggle()
                } label: {
                    Image("Edit")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 20)
                        .foregroundStyle(ThemeColor.blue)
                }
            } else {
                Menu {
                    Button{
                        withAnimation {
                            self.viewModel.offset = -(UIScreen.main.bounds.height - 356)
                            self.viewModel.lastOffset = self.viewModel.offset
                        }
                    } label: {
                        Text("Report user")
                    }
                } label: {
                    Image("more")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 20)
                        .frame(width: 20)
                        .foregroundStyle(ThemeColor.blue)
                }
            }
        }
        .padding(.horizontal,20)
    }
    
    var profileImageButtonView: some View {
        Button {
            isCameraOpen.toggle()
        } label: {
            profileImageView
                .overlay(alignment: .bottomTrailing) {
                    ZStack {
                        Circle()
                            .fill(.white)
                            .frame(width: 30,height: 30)
                            .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
                        
                        Image("Camera").resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16)
                            .foregroundColor(ThemeColor.blue)
                    }
                    
                }
        }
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
            if isMentorProfile || canConnectUser{
                aboutYouSection
                    .padding(.top,20)
            } else {
                aboutYouSection
            }
            interestTagSection
            currentlyDoQuestionSection
            whereLiveQuestionSection
            socialMediaSection
            otherQuestionsSection
        }
        .background(ThemeColor.lightBlue.opacity(0.26))
        .cornerRadius(12, corners: [.bottomLeft,.bottomRight])
    }
    
    var aboutYouSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("About You")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            Text(viewModel.profile?.about ?? "-")
                .font(.custom(CustomFontInter.Regular, size: 15))
        }
        .padding(.horizontal,11)
        .padding(.top,20)
    }
    
    var interestTagSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Interests")
                .font(.custom(CustomFontInter.Bold, size: 16))
                .padding(.horizontal,11)
            
            interestTagListView
        }
        
        .padding(.top,10)
    }
    
    var interestTagListView: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack(spacing: 5) {
                if canEditProfile {
                    ForEach(viewModel.profileInterest,id:\.self) { item in
                        HStack(spacing: 10) {
                            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(item.interestTag?.image ?? "")")).onSuccess { image, data, cache in
                            }
                            .resizable()
                            .placeholder {
                                ProgressView()
                                    .frame(width: 16,height: 16)
                                
                            }
                            .frame(width: 16,height: 16)
                            Text(item.interestTag?.name ?? "-")
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundStyle(.white)
                        }
                        .padding(.horizontal,20)
                        .padding(.vertical,16)
                        .background {
                            Capsule()
                                .fill(ThemeColor.blue)
                        }
                    }
                } else {
                    ForEach(viewModel.userInterestTags,id:\.self) { tag in
                        HStack(spacing: 10) {
                            Text(tag)
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundStyle(.white)
                        }
                        .padding(.horizontal,20)
                        .padding(.vertical,16)
                        .background {
                            Capsule()
                                .fill(ThemeColor.blue)
                        }
                    }
                }
            }
            .padding(.horizontal,10)
        }
    }
    
    var currentlyDoQuestionSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("What do you currently do?")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                Text(viewModel.profile?.currentlyDo ?? "-")
                    .font(.custom(CustomFontInter.Regular, size: 15))
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var whereLiveQuestionSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Where do you currently live?")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                Text(viewModel.profile?.nationality ?? "-")
                    .font(.custom(CustomFontInter.Regular, size: 15))
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var socialMediaSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Your Socials")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                SocialMediaView(image: "mdi_instagram", id: viewModel.profile?.socialLinks?.instagram ?? "-")
                
                SocialMediaView(image: "mdi_linkedin", id: viewModel.profile?.socialLinks?.linkedin ?? "-")
                
                SocialMediaView(image: "iconoir_tiktok", id: viewModel.profile?.socialLinks?.tiktok ?? "-")
                
                SocialMediaView(image: "ri_twitter-line", id: viewModel.profile?.socialLinks?.twitter ?? "-")
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var otherQuestionsSection: some View {
        VStack(spacing: 0) {
            ForEach(Array(viewModel.otherQuestionAnswer.keys), id: \.self) { key in
                VStack(alignment: .leading, spacing: 10) {
                    Text(key)
                        .font(.custom(CustomFontInter.Bold, size: 16))
                    
                    Text("\(viewModel.otherQuestionAnswer[key] ?? "-")")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.horizontal,11)
                .padding(.top,10)
            }
        }
        .padding(.bottom,36)
    }
    
    var reportProfileView: some View {
        ZStack {
            if self.viewModel.offset != 0 {
                Color.gray
                    .opacity((-self.viewModel.offset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Why do you want to report this profile?")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $reportUser)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .transparentScrolling()
                            .padding()
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            UIApplication.shared.endEditing()
                            withAnimation {
                                self.viewModel.offset = 0
                                self.viewModel.lastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            UIApplication.shared.endEditing()
                            self.viewModel.reportUser(userID: self.profileId ?? -1, description: reportUser)
                        } label: {
                            Text("Report Profile")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                .offset(y: (height) + 34)
                .offset(y: -self.viewModel.offset > 0 ? -self.viewModel.offset <= (height) ?  self.viewModel.offset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.offset = gestureOffset + self.viewModel.lastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.offset = 0
                            UIApplication.shared.endEditing()
                        } else if y < -100 {
                            self.viewModel.offset = -height
                        } else if y < 100 {
                            self.viewModel.offset = -height
                        }
                        self.viewModel.lastOffset = self.viewModel.offset
                        
                    }
                }))
            }
        }
    }
    
    var requestMentorView: some View {
        ZStack {
            if self.viewModel.requestOffset != 0 {
                Color.gray
                    .opacity((-self.viewModel.requestOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Message")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $viewModel.requestMessage)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .transparentScrolling()
                            .padding()
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            UIApplication.shared.endEditing()
                            withAnimation {
                                self.viewModel.requestOffset = 0
                                self.viewModel.requestLastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            UIApplication.shared.endEditing()
                            viewModel.sendMentorRequest(id: self.mentorId ?? -1, message: viewModel.requestMessage)
                        } label: {
                            Text("Send Mentorship Request")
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
    
    func didDismiss() {
        self.viewModel.getProfile()
    }
    
    func dismissImagePicker() {
        if let image = self.capturedImage {
            self.viewModel.updateProfileImage(image: image) {
                if let profile = viewModel.profile {
                    //self.profile.profile?.image = profile.image
                }
            }
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
    }
}



/*
 struct ProfileView: View {
     
     @EnvironmentObject var profile: TabBarViewModel
     @Environment (\.dismiss) var dismiss
     var canEditProfile: Bool
     @State private var openEditProfile: Bool = false
     @State private var reportUser: String = ""
     @State private var isCameraOpen: Bool = false
     @State private var capturedImage: UIImage?
     @StateObject var viewModel = ProfileViewModel()
     @GestureState var gestureOffset: CGFloat = 0.0
     var profileId: Int?
     
     init(canEdit: Bool = true) {
         self.canEditProfile = canEdit
     }
     
     init(id: Int,canEdit: Bool) {
         self.profileId = id
         self.canEditProfile = canEdit
     }
     
     var body: some View {
         ZStack {
             ThemeColor.background
                 .ignoresSafeArea()
             
             VStack {
                 headerView
                 ScrollView {
                     VStack {
                         
                         if canEditProfile {
                             profileImageButtonView
                                 .offset(y: -63.5)
                         } else {
                             profileImageView
                                 .offset(y: -63.5)
                         }
                         
                         
                         Text(viewModel.profile?.fullName ?? "-")
                             .font(.custom(CustomFontInter.Bold, size: 24))
                             .lineLimit(2)
                             .multilineTextAlignment(.center)
                             .padding(.horizontal,10)
                             .offset(y: -63.5)
                         
                         requestConnectMentorshiptButtons
                         
                             //.offset(y: -81)
                         
                         
                         profileDetailStackView
                             .offset(y: -63.5)
                     }
                     .frame(maxWidth: .infinity)
                     .background {
                         RoundedRectangle(cornerRadius: 12)
                             .stroke(ThemeColor.lightBlue)
                     }
                     .overlay(alignment: .topTrailing){
                         Text("Mentor")
                             .font(.custom(CustomFontInter.Bold, size: 12))
                             .foregroundStyle(ThemeColor.pink)
                             .padding(.horizontal,16)
                             .padding(.vertical,8)
                             .background(Color(uiColor: UIColor(red: 0.837, green: 0.837, blue: 0.837, alpha: 0.28)))
                             .clipShape(Capsule())
                             .padding(10)
                     }
                     .padding(.horizontal,24)
                     .padding(.top,63.5)
                 }
             }
             
             reportProfileView
             
             .navigationBarBackButtonHidden(true)
             .navigationBarHidden(true)
         }
         .fullScreenCover(isPresented: $isCameraOpen, onDismiss: dismissImagePicker) {
             ImagePickerView(sourceType: .camera) { image in
                 self.capturedImage = image
             }
         }
         
         .fullScreenCover(isPresented: $openEditProfile, onDismiss: didDismiss) {
             if viewModel.profile != nil {
                 EditProfileView(profile: viewModel.profile!,questions: self.viewModel.otherQuestionAnswer,ethnicities: viewModel.ethnicities,currentlyDo: viewModel.currentlyDo, countries: viewModel.countries)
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
         .onAppear{
             
 //            if let id = self.profileId {
 //                viewModel.getProfile(id: id)
 //            } else {
 //                viewModel.getValues()
 //                viewModel.getProfile()
 //            }
         }
     }
     
     var headerView: some View {
         HStack {
             Button {
                 dismiss()
             } label: {
                 Image("BackArrow")
                     .resizable()
                     .aspectRatio(contentMode: .fit)
                     .frame(height: 21)
             }
             
             Spacer()
             if canEditProfile {
                 Button {
                     openEditProfile.toggle()
                 } label: {
                     Image("Edit")
                         .resizable()
                         .aspectRatio(contentMode: .fit)
                         .frame(height: 20)
                 }
             } else {
                 Menu {
                     Button{
                         withAnimation {
                             self.viewModel.offset = -(UIScreen.main.bounds.height - 356)
                             self.viewModel.lastOffset = self.viewModel.offset
                         }
                     } label: {
                         Text("Report user")
                     }
                 } label: {
                     Image("more")
                         .resizable()
                         .aspectRatio(contentMode: .fit)
                         .frame(height: 20)
                         .frame(width: 20)
                 }
             }
         }
         .padding(.horizontal,20)
     }
     
     var profileImageButtonView: some View {
         Button {
             isCameraOpen.toggle()
         } label: {
             profileImageView
                 .overlay(alignment: .bottomTrailing) {
                     ZStack {
                         Circle()
                             .fill(.white)
                             .frame(width: 30,height: 30)
                             .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
                         
                         Image("Camera").resizable()
                             .aspectRatio(contentMode: .fit)
                             .frame(width: 16)
                             .foregroundColor(.accentColor)
                     }
                     
                 }
         }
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
         .indicator(.activity)
         .scaledToFill()
         .frame(width: 127,height: 127)
         .clipShape(Circle())
         .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
     }
     
     var requestConnectMentorshiptButtons: some View {
         GeometryReader { proxy in
             let size = proxy.size.width
             HStack{
 //                Button {
 //
 //                } label: {
 //                    Text("Request Mentorship")
 //                }
 //                .buttonStyle(PrimaryButton(height: 35))
 //                .frame(width: size / 2)
                 
                 Button {
                     
                 } label: {
                     Text("Connect")
                 }
                 .buttonStyle(PrimaryButton(height: 35))
                 .frame(width: size / 2)
                 .frame(maxWidth: .infinity)
             }
             .padding(.horizontal,11)
             .offset(y: 17.5)
         }
     }
     
     var profileDetailStackView: some View {
         VStack(alignment: .leading, spacing: 10) {
             aboutYouSection
             interestTagSection
             currentlyDoQuestionSection
             whereLiveQuestionSection
             socialMediaSection
             otherQuestionsSection
         }
         .background(ThemeColor.lightBlue.opacity(0.26))
         .cornerRadius(12, corners: [.bottomLeft,.bottomRight])
         .padding(.bottom,-63)
     }
     
     var aboutYouSection: some View {
         VStack(alignment: .leading, spacing: 10) {
             Text("About You")
                 .font(.custom(CustomFontInter.Bold, size: 16))
             
             Text(viewModel.profile?.about ?? "-")
                 .font(.custom(CustomFontInter.Regular, size: 15))
         }
         .padding(.horizontal,11)
         .padding(.top,20)
     }
     
     var interestTagSection: some View {
         VStack(alignment: .leading, spacing: 10) {
             Text("Your Interests")
                 .font(.custom(CustomFontInter.Bold, size: 16))
                 .padding(.horizontal,11)
             
             interestTagListView
         }
         
         .padding(.top,10)
     }
     
     var interestTagListView: some View {
         ScrollView(.horizontal,showsIndicators: false) {
             HStack(spacing: 5) {
                 if canEditProfile {
                     ForEach(viewModel.profileInterest,id:\.self) { item in
                         HStack(spacing: 10) {
                             WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(item.interestTag?.image ?? "")")).onSuccess { image, data, cache in
                             }
                             .resizable()
                             .placeholder {
                                 ProgressView()
                                     .frame(width: 16,height: 16)
                                 
                             }
                             .indicator(.activity)
                             .frame(width: 16,height: 16)
                             Text(item.interestTag?.name ?? "-")
                                 .font(.custom(CustomFontInter.Medium, size: 14))
                                 .foregroundStyle(.white)
                         }
                         .padding(.horizontal,20)
                         .padding(.vertical,16)
                         .background {
                             Capsule()
                                 .fill(ThemeColor.blue)
                         }
                     }
                 } else {
                     ForEach(viewModel.userInterestTags,id:\.self) { tag in
                         HStack(spacing: 10) {
                             Text(tag)
                                 .font(.custom(CustomFontInter.Medium, size: 14))
                                 .foregroundStyle(.white)
                         }
                         .padding(.horizontal,20)
                         .padding(.vertical,16)
                         .background {
                             Capsule()
                                 .fill(ThemeColor.blue)
                         }
                     }
                 }
             }
             .padding(.horizontal,10)
         }
     }
     
     var currentlyDoQuestionSection: some View {
         VStack(spacing: 0) {
             VStack(alignment: .leading, spacing: 10) {
                 Text("What do you currently do?")
                     .font(.custom(CustomFontInter.Bold, size: 16))
                 
                 Text(viewModel.profile?.currentlyDo ?? "-")
                     .font(.custom(CustomFontInter.Regular, size: 15))
             }
             .padding(.horizontal,11)
             .padding(.top,10)
         }
     }
     
     var whereLiveQuestionSection: some View {
         VStack(spacing: 0) {
             VStack(alignment: .leading, spacing: 10) {
                 Text("Where do you currently live?")
                     .font(.custom(CustomFontInter.Bold, size: 16))
                 
                 Text(viewModel.profile?.nationality ?? "-")
                     .font(.custom(CustomFontInter.Regular, size: 15))
             }
             .padding(.horizontal,11)
             .padding(.top,10)
         }
     }
     
     var socialMediaSection: some View {
         VStack(spacing: 0) {
             VStack(alignment: .leading, spacing: 10) {
                 Text("Your Socials")
                     .font(.custom(CustomFontInter.Bold, size: 16))
                 
                 SocialMediaView(image: "mdi_instagram", id: viewModel.profile?.socialLinks?.instagram ?? "-")
                 
                 SocialMediaView(image: "mdi_linkedin", id: viewModel.profile?.socialLinks?.linkedin ?? "-")
                 
                 SocialMediaView(image: "iconoir_tiktok", id: viewModel.profile?.socialLinks?.tiktok ?? "-")
                 
                 SocialMediaView(image: "ri_twitter-line", id: viewModel.profile?.socialLinks?.twitter ?? "-")
             }
             .padding(.horizontal,11)
             .padding(.top,10)
         }
     }
     
     var otherQuestionsSection: some View {
         VStack(spacing: 0) {
             ForEach(Array(viewModel.otherQuestionAnswer.keys), id: \.self) { key in
                 VStack(alignment: .leading, spacing: 10) {
                     Text(key)
                         .font(.custom(CustomFontInter.Bold, size: 16))
                     
                     Text("\(viewModel.otherQuestionAnswer[key] ?? "-")")
                         .font(.custom(CustomFontInter.Regular, size: 15))
                 }
                 .frame(maxWidth: .infinity,alignment: .leading)
                 .padding(.horizontal,11)
                 .padding(.top,10)
             }
         }
         .padding(.bottom,36)
     }
     
     var reportProfileView: some View {
         ZStack {
             if self.viewModel.offset != 0 {
                 Color.gray
                     .opacity((-self.viewModel.offset / UIScreen.main.bounds.height) * 0.7)
                     .ignoresSafeArea(.all,edges: .top)
             }
             
             GeometryReader { proxy in
                 let height = proxy.frame(in: .global).height
                 ZStack {
                     ThemeColor.background
                         .cornerRadius(16, corners: [.topLeft,.topRight])
                     
                     VStack(alignment: .leading) {
                         Text("Why do you want to report this profile?")
                             .font(.custom(CustomFontInter.Bold, size: 16))
                         
                         TextEditor(text: $reportUser)
                             .font(.custom(CustomFontInter.Regular, size: 15))
                             .transparentScrolling()
                             .padding()
                             .frame(height: 200)
                             .cornerRadius(28, corners: .allCorners)
                             .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                             .overlay {
                                 RoundedRectangle(cornerRadius: 28)
                                     .stroke(ThemeColor.lightBlue)
                             }
                         
                         Button {
                             UIApplication.shared.endEditing()
                             withAnimation {
                                 self.viewModel.offset = 0
                                 self.viewModel.lastOffset = 0
                             }
                             
                         } label: {
                             Text("Cancel")
                         }
                         .buttonStyle(SecondryButton())
                         .padding(.top,20)
                         
                         Button {
                             UIApplication.shared.endEditing()
                             self.viewModel.reportUser(userID: self.profileId ?? -1, description: reportUser)
                         } label: {
                             Text("Report Profile")
                         }
                         .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                     }
                     .frame(maxHeight: .infinity,alignment: .top)
                     .padding(.horizontal,24)
                     .padding(.top,24)
                 }
                 .offset(y: (height) + 34)
                 .offset(y: -self.viewModel.offset > 0 ? -self.viewModel.offset <= (height) ?  self.viewModel.offset : -(height) : 0)
                 .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                     out = value.translation.height
                     print(value.translation.height)
                     DispatchQueue.main.async {
                         self.self.viewModel.offset = gestureOffset + self.viewModel.lastOffset
                     }
                 }).onEnded({ value in
                     let y = value.translation.height
                     withAnimation {
                         if y > 100 {
                             self.viewModel.offset = 0
                             UIApplication.shared.endEditing()
                         } else if y < -100 {
                             self.viewModel.offset = -height
                         } else if y < 100 {
                             self.viewModel.offset = -height
                         }
                         self.viewModel.lastOffset = self.viewModel.offset
                         
                     }
                 }))
             }
         }
     }
     
     func didDismiss() {
         self.viewModel.getProfile()
     }
     
     func dismissImagePicker() {
         if let image = self.capturedImage {
             self.viewModel.updateProfileImage(image: image) {
                 if let profile = viewModel.profile {
                     self.profile.profile?.image = profile.image
                 }
             }
         }
     }
 }

 struct ProfileView_Previews: PreviewProvider {
     static var previews: some View {
         ProfileView()
     }
 }
 */



struct ProfileView2: View
{
    
    @EnvironmentObject var profile: TabBarViewModel
    @Environment (\.dismiss) var dismiss
    var canEditProfile: Bool
    var isMentorProfile: Bool
    var isRequestSent: Bool
    var canConnectUser: Bool
    var commingFromMentor: Bool
    var canChat: Bool
    @State private var openEditProfile: Bool = false
    @State private var reportUser: String = ""
    @State private var isCameraOpen: Bool = false
    @State private var capturedImage: UIImage?
    @StateObject var viewModel = ProfileViewModel()
    @GestureState var gestureOffset: CGFloat = 0.0
    var profileId: Int?
    var mentorId: Int?
    var isMyMentor:Bool
    
    init(canEdit: Bool = true,canConnectUser: Bool = false) {
        self.canEditProfile = canEdit
        self.isMentorProfile = false
        self.canConnectUser = canConnectUser
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int,canEdit: Bool,canConnected: Bool = false) {
        self.profileId = id
        self.canEditProfile = canEdit
        self.isMentorProfile = false
        self.canConnectUser = canConnected
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int,isMentor: Bool,mentorId: Int,requestSent: Bool) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = isMentor
        self.canConnectUser = false
        self.mentorId = mentorId
        self.isRequestSent = requestSent
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = false
    }
    
    init(id: Int, canChat: Bool) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = false
        self.canConnectUser = false
        self.isRequestSent = false
        self.commingFromMentor = true
        self.canChat = canChat
        self.isMyMentor = false
    }
    
    init(id: Int) {
        self.profileId = id
        self.canEditProfile = false
        self.isMentorProfile = false
        self.canConnectUser = false
        self.isRequestSent = false
        self.commingFromMentor = false
        self.canChat = false
        self.isMyMentor = true
    }
    
    
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                headerView
                ScrollView {
                    VStack {
                        Text(viewModel.profile?.fullName ?? "")
                            .font(.custom(CustomFontInter.Bold, size: 24))
                            .lineLimit(2)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,10)
                            .padding(.top,73)
                        
                        if isMentorProfile {
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    if isMentorProfile {
                                        if viewModel.isRequestSent || self.isRequestSent {
                                            Text("Request sent")
                                                .font(.custom(CustomFontInter.Bold, size: 15))
                                                .foregroundColor(ThemeColor.pink)
                                                .frame(width: UIScreen.main.bounds.width / 2)
                                                .frame(height: 35)
                                                .background(Capsule().fill(.white))
                                                .background(Capsule().stroke(lineWidth: 2).foregroundColor(ThemeColor.pink))
                                        } else {
                                            Button {
                                                withAnimation {
                                                    self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                                    self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                                }
                                            } label: {
                                                Text("Request Mentorship")
                                            }
                                            .buttonStyle(PrimaryButton(height: 35))
                                            .frame(width: UIScreen.main.bounds.width / 2)
                                            .frame(maxWidth: .infinity)
                                        }
                                    } else {
                                        Button {
                                            dismiss()
                                        } label: {
                                            Text("Connect")
                                        }
                                        .buttonStyle(PrimaryButton(height: 35))
                                        .frame(width: UIScreen.main.bounds.width / 2)
                                        .frame(maxWidth: .infinity)
                                    }
                                }
                        } else if commingFromMentor && self.canChat{
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    NavigationLink {
                                        ChatView(id: viewModel.profile?.id ?? -1,
                                                 senderImage: viewModel.profile?.image ?? "",
                                                 name: viewModel.profile?.fullName ?? "")
                                        .environmentObject(profile)
                                    } label: {
                                        Text("Chat")
                                    }
                                    .buttonStyle(PrimaryButton(height: 35))
                                    .frame(width: UIScreen.main.bounds.width / 2)
                                    .frame(maxWidth: .infinity)
                                }
                        } else if canConnectUser {
                            profileDetailStackView
                                .padding(.top, 17.5)
                                .overlay(alignment: .top) {
                                    Button {
                                        viewModel.connectUser(id: self.profileId ?? -1) {
                                            self.dismiss()
                                        }
                                    } label: {
                                        Text("Connect")
                                    }
                                    .buttonStyle(PrimaryButton(height: 35))
                                    .frame(width: UIScreen.main.bounds.width / 2)
                                    .frame(maxWidth: .infinity)
                                }
                        } else {
                            profileDetailStackView
                        }
                        
                    }
                    .frame(maxWidth: .infinity)
                    .background {
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(ThemeColor.lightBlue)
                    }
                    .overlay(alignment: .topTrailing){
                        if isMentorProfile {
                            Text("Mentor")
                                .font(.custom(CustomFontInter.Bold, size: 12))
                                .foregroundStyle(ThemeColor.pink)
                                .padding(.horizontal,16)
                                .padding(.vertical,8)
                                .background(Color(uiColor: UIColor(red: 0.837, green: 0.837, blue: 0.837, alpha: 0.28)))
                                .clipShape(Capsule())
                                .padding(10)
                        }
                    }
                    .overlay(alignment: .top){
                        if canEditProfile {
                            profileImageButtonView
                                .offset(y: -63.5)
                        } else {
                            profileImageView
                                .offset(y: -63.5)
                        }
                    }
                    .padding(.horizontal,24)
                    .padding(.top,63.5)
                }
            }
            
            reportProfileView
            requestMentorView
            
            .navigationBarBackButtonHidden(true)
            .navigationBarHidden(true)
        }
        .fullScreenCover(isPresented: $isCameraOpen, onDismiss: dismissImagePicker) {
            ImagePicker(image: self.$capturedImage)
//            ImagePickerView(sourceType: .camera) { image in
//                self.capturedImage = image
//            }
        }
        
        .fullScreenCover(isPresented: $openEditProfile, onDismiss: didDismiss) {
            if viewModel.profile != nil {
                EditProfileView(profile: viewModel.profile!,questions: self.viewModel.otherQuestionAnswer,ethnicities: viewModel.ethnicities,currentlyDo: viewModel.currentlyDo, countries: viewModel.countries)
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
        .onAppear{
            if let id = self.profileId {
                if isMentorProfile || isMyMentor{
                    viewModel.getMentorMenteeProfile(id: id)
                } else {
                    viewModel.getProfile(id: id)
                }
            } else {
                viewModel.getValues()
                viewModel.getProfile()
            }
        }
    }
    
    var headerView: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
                    .foregroundStyle(ThemeColor.blue)
            }
            
            Spacer()
            if canEditProfile {
                Button {
                    openEditProfile.toggle()
                } label: {
                    Image("Edit")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 20)
                        .foregroundStyle(ThemeColor.blue)
                }
            } else {
                Menu {
                    Button{
                        withAnimation {
                            self.viewModel.offset = -(UIScreen.main.bounds.height - 356)
                            self.viewModel.lastOffset = self.viewModel.offset
                        }
                    } label: {
                        Text("Report user")
                    }
                } label: {
                    Image("more")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 20)
                        .frame(width: 20)
                        .foregroundStyle(ThemeColor.blue)
                }
            }
        }
        .padding(.horizontal,20)
    }
    
    var profileImageButtonView: some View {
        Button {
            isCameraOpen.toggle()
        } label: {
            profileImageView
                .overlay(alignment: .bottomTrailing) {
                    ZStack {
                        Circle()
                            .fill(.white)
                            .frame(width: 30,height: 30)
                            .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
                        
                        Image("Camera").resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 16)
                            .foregroundColor(ThemeColor.blue)
                    }
                    
                }
        }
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
            if isMentorProfile || canConnectUser{
                aboutYouSection
                    .padding(.top,20)
            } else {
                aboutYouSection
            }
            interestTagSection
            currentlyDoQuestionSection
            whereLiveQuestionSection
            socialMediaSection
            otherQuestionsSection
        }
        .background(ThemeColor.lightBlue.opacity(0.26))
        .cornerRadius(12, corners: [.bottomLeft,.bottomRight])
    }
    
    var aboutYouSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("About You")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            Text(viewModel.profile?.about ?? "-")
                .font(.custom(CustomFontInter.Regular, size: 15))
        }
        .padding(.horizontal,11)
        .padding(.top,20)
    }
    
    var interestTagSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Interests")
                .font(.custom(CustomFontInter.Bold, size: 16))
                .padding(.horizontal,11)
            
            interestTagListView
        }
        
        .padding(.top,10)
    }
    
    var interestTagListView: some View {
        ScrollView(.horizontal,showsIndicators: false) {
            HStack(spacing: 5) {
                if canEditProfile {
                    ForEach(viewModel.profileInterest,id:\.self) { item in
                        HStack(spacing: 10) {
                            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(item.interestTag?.image ?? "")")).onSuccess { image, data, cache in
                            }
                            .resizable()
                            .placeholder {
                                ProgressView()
                                    .frame(width: 16,height: 16)
                                
                            }
                            .frame(width: 16,height: 16)
                            Text(item.interestTag?.name ?? "-")
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundStyle(.white)
                        }
                        .padding(.horizontal,20)
                        .padding(.vertical,16)
                        .background {
                            Capsule()
                                .fill(ThemeColor.blue)
                        }
                    }
                } else {
                    ForEach(viewModel.userInterestTags,id:\.self) { tag in
                        HStack(spacing: 10) {
                            Text(tag)
                                .font(.custom(CustomFontInter.Medium, size: 14))
                                .foregroundStyle(.white)
                        }
                        .padding(.horizontal,20)
                        .padding(.vertical,16)
                        .background {
                            Capsule()
                                .fill(ThemeColor.blue)
                        }
                    }
                }
            }
            .padding(.horizontal,10)
        }
    }
    
    var currentlyDoQuestionSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("What do you currently do?")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                Text(viewModel.profile?.currentlyDo ?? "-")
                    .font(.custom(CustomFontInter.Regular, size: 15))
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var whereLiveQuestionSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Where do you currently live?")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                Text(viewModel.profile?.nationality ?? "-")
                    .font(.custom(CustomFontInter.Regular, size: 15))
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var socialMediaSection: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 10) {
                Text("Your Socials")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                
                SocialMediaView(image: "mdi_instagram", id: viewModel.profile?.socialLinks?.instagram ?? "-")
                
                SocialMediaView(image: "mdi_linkedin", id: viewModel.profile?.socialLinks?.linkedin ?? "-")
                
                SocialMediaView(image: "iconoir_tiktok", id: viewModel.profile?.socialLinks?.tiktok ?? "-")
                
                SocialMediaView(image: "ri_twitter-line", id: viewModel.profile?.socialLinks?.twitter ?? "-")
            }
            .padding(.horizontal,11)
            .padding(.top,10)
        }
    }
    
    var otherQuestionsSection: some View {
        VStack(spacing: 0) {
            ForEach(Array(viewModel.otherQuestionAnswer.keys), id: \.self) { key in
                VStack(alignment: .leading, spacing: 10) {
                    Text(key)
                        .font(.custom(CustomFontInter.Bold, size: 16))
                    
                    Text("\(viewModel.otherQuestionAnswer[key] ?? "-")")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.horizontal,11)
                .padding(.top,10)
            }
        }
        .padding(.bottom,36)
    }
    
    var reportProfileView: some View {
        ZStack {
            if self.viewModel.offset != 0 {
                Color.gray
                    .opacity((-self.viewModel.offset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Why do you want to report this profile?")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $reportUser)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .transparentScrolling()
                            .padding()
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            UIApplication.shared.endEditing()
                            withAnimation {
                                self.viewModel.offset = 0
                                self.viewModel.lastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            UIApplication.shared.endEditing()
                            self.viewModel.reportUser(userID: self.profileId ?? -1, description: reportUser)
                        } label: {
                            Text("Report Profile")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                .offset(y: (height) + 34)
                .offset(y: -self.viewModel.offset > 0 ? -self.viewModel.offset <= (height) ?  self.viewModel.offset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.offset = gestureOffset + self.viewModel.lastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.offset = 0
                            UIApplication.shared.endEditing()
                        } else if y < -100 {
                            self.viewModel.offset = -height
                        } else if y < 100 {
                            self.viewModel.offset = -height
                        }
                        self.viewModel.lastOffset = self.viewModel.offset
                        
                    }
                }))
            }
        }
    }
    
    var requestMentorView: some View {
        ZStack {
            if self.viewModel.requestOffset != 0 {
                Color.gray
                    .opacity((-self.viewModel.requestOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Message")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $viewModel.requestMessage)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .transparentScrolling()
                            .padding()
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            UIApplication.shared.endEditing()
                            withAnimation {
                                self.viewModel.requestOffset = 0
                                self.viewModel.requestLastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            UIApplication.shared.endEditing()
                            viewModel.sendMentorRequest(id: self.mentorId ?? -1, message: viewModel.requestMessage)
                        } label: {
                            Text("Send Mentorship Request")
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
    
    func didDismiss() {
        self.viewModel.getProfile()
    }
    
    func dismissImagePicker() {
        if let image = self.capturedImage {
            self.viewModel.updateProfileImage(image: image) {
                if let profile = viewModel.profile {
                    self.profile.profile?.image = profile.image
                }
            }
        }
    }
}
