//
//  SettingView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 06/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct SettingView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject var viewModel = SettingViewModel()
    @State private var isCameraOpen: Bool = false
    @State private var deleteAccount: Bool = false
    @State private var capturedImage: UIImage?
    @GestureState var gestureOffset: CGFloat = 0.0
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
    @State private var openCameraOption: Bool = false
    @State private var isCameraSelected: Bool = false
    @State private var isGallerySelected: Bool = false
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            ScrollView(.vertical,showsIndicators: false) {
                VStack(spacing: 10) {
                    profileView
                        .padding(.horizontal,20)
                    
                    VStack(spacing: 0) {
                        NavigationLink {
                            SubscriptionPlanView()
                        } label: {
                            SettingViewCell(image: "Subscription", title: "Subscription")
                        }
                        
                        NavigationLink {
                            CommunityView()
                                .environmentObject(profile)
                        } label: {
                            SettingViewCell(image: "Community 1", title: "Community")
                        }
                        
                        NavigationLink {
                            SavedItemView()
                                .environmentObject(profile)
                        } label: {
                            SettingViewCell(image: "UnSaved", title: "Saved Items")
                        }
                    }
                    .padding(.horizontal,20)
                    
                    Divider()
                        .overlay(ThemeColor.lightBlue)
                        .padding(.horizontal,20)
                    
                    VStack(spacing: 0) {
                        NavigationLink {
                            AboutScreen()
                        } label: {
                            SettingViewCell(image: "AboutUs", title: "About us")
                        }
                        
                        Button {
                            withAnimation {
                                self.viewModel.contactOffset = -(UIScreen.main.bounds.height - 356)
                                self.viewModel.contactLastOffset = self.viewModel.contactOffset
                            }
                        } label: {
                            SettingViewCell(image: "ContactUs", title: "Contact us")
                        }
                        
                        NavigationLink {
                            TermConditionPrivacyPolicyView(title: "Term and Conditions",url: "https://drive.google.com/drive/folders/1a5QGjNuMC8ymBiq4-p5Zi22NgR3IM8AY")
                        } label: {
                            SettingViewCell(image: "TermCondition", title: "Term and Conditions")
                        }
                        
                        NavigationLink {
                            TermConditionPrivacyPolicyView(title: "Privacy Policy",url: "https://drive.google.com/drive/folders/1a5QGjNuMC8ymBiq4-p5Zi22NgR3IM8AY")
                        } label: {
                            SettingViewCell(image: "PrivacyPolicy", title: "Privacy Policy")
                        }
                        
                        Button {
                            viewModel.logoutUser()
                        } label: {
                            Text("Logout")
                                .font(.custom(CustomFontInter.Bold, size: 15))
                                .foregroundColor(ThemeColor.pink)
                                .frame(maxWidth: .infinity)
                                .frame(height: 40)
                                .background(Capsule().stroke(lineWidth: 2).foregroundColor(ThemeColor.pink))
                        }
                        .padding(.top,12)
                    }
                    .padding(.horizontal,20)
                    
                    
                    Divider()
                        .overlay(ThemeColor.lightBlue)
                        .padding(.horizontal,20)
                    
                    Button {
                        deleteAccount.toggle()
                    } label: {
                        HStack(spacing: 18) {
                            Image("Bin")
                                .resizable()
                                .frame(width: 30,height: 30)
                                .foregroundStyle(ThemeColor.pink)
                            
                            Text("Delete Account")
                                .font(.custom(CustomFontInter.SemiBold, size: 16))
                                .foregroundStyle(ThemeColor.pink)
                            
                            Spacer()
                        }
                        .padding(.vertical,10)
                    }
                    .padding(.horizontal,20)
                }
            }
            contactUsView
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        
        .confirmationDialog("Select an option", isPresented: $openCameraOption, titleVisibility: .visible) {
            Button {
                self.isCameraSelected = true
            } label: {
                Text("Camera")
            }
            
            Button {
                self.isGallerySelected = true
            } label: {
                Text("Gallery")
            }
        }
        .fullScreenCover(isPresented: $isGallerySelected, onDismiss: dismissImagePicker) {
            ImagePicker(image: $capturedImage)
        }
        .fullScreenCover(isPresented: $isCameraSelected, onDismiss: dismissImagePicker) {
//            PhotoPicker(image: self.$capturedImage, isActive: $isCameraSelected)
            ImagePickerView(sourceType: .camera) { image in
                self.capturedImage = image
            }
        }
//        .fullScreenCover(isPresented: $isCameraOpen, onDismiss: dismissImagePicker) {
//            ImagePickerView(sourceType: .camera) { image in
//                self.capturedImage = image
//            }
//        }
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
        .alert("Are you Sure,it will delete all your information and all the details of your account from the Careership.If you are a subscribed user that subscription will be lost.", isPresented: $deleteAccount) {
            Button("Cancel", role: .cancel) { 
                print("Cancel")
            }
            Button("Delete",role: .destructive) {
                viewModel.deleteAccount()
            }
        }
    }
    
    func dismissImageCameraSelection() {
//        if let image = self.capturedImage {
//            self.viewModel.uploadImage(image: image,to: self.id, from:profile.profile?.id ?? -1)
//        }
    }
    
    
    var profileView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 10) {
                profileImageButtonView
                VStack(alignment: .leading) {
                    Text(profile.profile?.fullName ?? "")
                        .font(.custom(CustomFontInter.Bold, size: 18))
                        .lineLimit(1)
                    Text(profile.profile?.about ?? "")
                        .font(.custom(CustomFontInter.Medium, size: 14))
                        .lineLimit(2)
                }
                Spacer()
                NavigationLink {
                    ProfileView()
                } label: {
                    Image("Edit")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 20)
                        .foregroundStyle(ThemeColor.blue)
                }
            }
            Divider()
                .overlay(ThemeColor.lightBlue)
                .padding(.top,20)
        }
    }
    
    func dismissImagePicker() {
        if let image = self.capturedImage {
            self.viewModel.updateProfileImage(image: image) { image in
                if let img = image {
                    self.profile.profile?.image = img
                }
            }
        }
    }
    
    var profileImageButtonView: some View {
        Button {
            openCameraOption.toggle()
           // isCameraOpen.toggle()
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
                            .foregroundStyle(ThemeColor.blue)
                    }
                    
                }
        }
    }
    
    var profileImageView: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(profile.profile?.image ?? "")")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 63.5)
                .fill(.white)
                .frame(width: 80,height: 80)

        }
        .scaledToFill()
        .frame(width: 80,height: 80)
        .clipShape(Circle())
        .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
    }
    
    var contactUsView: some View {
        ZStack {
            if self.viewModel.contactOffset != 0 {
                Color.gray
                    .opacity((-self.viewModel.contactOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Message Your Message")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $viewModel.emailTxt)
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
                                self.viewModel.contactOffset = 0
                                self.viewModel.contactLastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        Button {
                            UIApplication.shared.endEditing()
                            if viewModel.emailTxt.count < 1
                            {
                                viewModel.isFailed = true
                                viewModel.errorMessage = "Please add some reason to contact"
                                return
                            }
                            viewModel.contactUsEmail(email: profile.profile?.email ?? "",
                                                     message: viewModel.emailTxt)
                        } label: {
                            Text("Submit")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                .offset(y: (height) + 34)
                .offset(y: -self.viewModel.contactOffset > 0 ? -self.viewModel.contactOffset <= (height) ?  self.viewModel.contactOffset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.contactOffset = gestureOffset + self.viewModel.contactLastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.contactOffset = 0
                            UIApplication.shared.endEditing()
                        } else if y < -100 {
                            self.viewModel.contactOffset = -height
                        } else if y < 100 {
                            self.viewModel.contactOffset = -height
                        }
                        self.viewModel.contactLastOffset = self.viewModel.contactOffset
                    }
                }))
            }
        }
    }
}

struct SettingViewCell: View {
    
    var image: String
    var title: String
    
    init(image: String, title: String) {
        self.image = image
        self.title = title
    }
    
    var body: some View {
        HStack(spacing: 18) {
            Image(image)
                .resizable()
                .frame(width: 30,height: 30)
                .foregroundStyle(ThemeColor.blue)
            
            Text(title)
                .font(.custom(CustomFontInter.SemiBold, size: 16))
                .foregroundStyle(.black)
            
            Spacer()
            
            Image("RightChevron")
                .resizable()
                .frame(width: 30,height: 30)
                .foregroundStyle(ThemeColor.blue)
        }
        
        .padding(.vertical,10)
    }
}
