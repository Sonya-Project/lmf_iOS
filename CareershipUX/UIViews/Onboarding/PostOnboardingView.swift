//
//  PostOnboardingView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 12/09/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct PostOnboardingView: View {

    @State private var ethnicity: String = ""
    @State private var gender: String = ""
    @State private var currentJob: String = ""
    @State private var nationality: String = ""
    
    @State private var isCameraOpen: Bool = false
    @State private var capturedImage: UIImage?
    
    @State private var openCameraOption: Bool = false
    @State private var isCameraSelected: Bool = false
    @State private var isGallerySelected: Bool = false
    
    private var poseImage: Image!
    
    @StateObject var viewModel = PostOnboardingViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                titleView
                horizontalScroll
                bottomView
            }
            .padding(.top,24)
            .navigationBarBackButtonHidden(true)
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
//        .sheet(isPresented: $isCameraOpen) {
//            ImagePickerView(sourceType: .camera) { image in
//                withAnimation(.easeInOut(duration: 0.3)) {
//                    self.capturedImage = image
//                }
//            }
//        }
        .overlay{
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.isFailed) {
        } message: {
            Text(viewModel.errorMessage)
        }
        .onAppear(perform: {
            self.viewModel.getInterestTags()
        })
    }
    
    func dismissImagePicker() {
//        if let image = self.capturedImage {
//            self.viewModel.updateProfileImage(image: image) { image in
//                if let img = image {
//                    self.profile.profile?.image = img
//                }
//            }
//        }
    }
    
    var titleView: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Welcome \(viewModel.getUser()?.full_name ?? "-")!")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                
                Text("Let us get to know you better, for a more personalised experience. ")
                    .font(.custom(CustomFontInter.Medium, size: 16))
            }
            Spacer()
        }
        .padding(.horizontal,24)
    }
    
    var horizontalScroll: some View {
        TabView(selection: $viewModel.currentStep) {
            interestViewList
                .tag(1)
            personalInformationView
                .tag(2)
            takePicture
                .tag(3)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
    }
    
    var interestViewList: some View {
        VStack {
            HStack {
                Text("Pick your interests")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                Spacer()
            }
            ScrollView(.vertical,showsIndicators: false) {
                VStack(alignment: .leading,spacing: 15) {
                    ForEach(viewModel.interestTagsList,id: \.self) { row in
                        HStack {
                            ForEach(row,id: \.self) { tag in
                                Button {
                                    viewModel.addRemoveInterestTag(tag: tag)
                                } label: {
                                    InterestTagCapsuleView(tag: tag)
                                }
                            }
                            Spacer()
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal,1)
                .padding(.vertical,1)
            }
        }
        .padding(.top,24)
        .padding(.horizontal,24)
    }
    
    var personalInformationView: some View {
        ScrollView(.vertical,showsIndicators: false) {
            VStack(spacing:41) {
                HStack {
                    Text("Personal Information")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                    Spacer()
                }
                
                VStack(alignment: .leading,spacing: 20) {
                    PickerTextfield(title: "What is your ethnicity?", placeholder: "Choose ethnicity", pickerData: viewModel.ethnicities, text: $ethnicity)
                    
                    PickerTextfield(title: "How do you identify?", placeholder: "Choose gender", pickerData: ["Male","Female","Prefer not to say","Non Binary","Other"], text: $gender)
                    
                    PickerTextfield(title: "What do you currently do?", placeholder: "What do you currently do?", pickerData: viewModel.currentlyDo, text: $currentJob)
                    
                    PickerTextfield(title: "Where do you live?", placeholder: "Where do you live?", pickerData: viewModel.countries, text: $nationality)
                    
                }
            }
        }
        .padding(.horizontal,24)
    }
    
    var takePicture: some View {
        GeometryReader { geo in
            VStack(spacing: 28) {
                VStack(spacing: 19) {
                    VStack(alignment: .leading, spacing: 14) {
                        Text("Verify you identity")
                            .font(.custom(CustomFontInter.Bold, size: 20))
                        
                        Text("Copy the pose in the picture below and take a selfie. If they match, your profile will be verified")
                            .font(.custom(CustomFontInter.Medium, size: 16))
                        
                    }
                    
                    ZStack {
                        
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(uiColor: UIColor(red: 217/255, green: 217/255, blue: 217/255, alpha: 0.3)))
                        
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(style: StrokeStyle(lineWidth: 1,dash: [10]))
                            .foregroundColor(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)))
                        

                        if capturedImage != nil {
                            Image(uiImage: capturedImage!)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        }
                    }
                    .frame(maxWidth: geo.size.width,maxHeight: geo.size.width)
                    .overlay(alignment: capturedImage != nil ? .bottomLeading : .center) {
                        if capturedImage != nil {
                            WebImage(url: URL(string: viewModel.randomPoseImage?.url ?? "")).onSuccess { image, data, cache in
                            }
                            .resizable()
                            .placeholder {
                                ProgressView()
                                    .frame(width: 16,height: 16)
                                
                            }
                            .aspectRatio(contentMode: .fit)
                            .frame(width: geo.size.width * 0.4, height: geo.size.width * 0.4)
                            .cornerRadius(20)
                            .padding([.leading,.bottom], 12)
                        } else {
                            WebImage(url: URL(string: viewModel.randomPoseImage?.url ?? "")).onSuccess { image, data, cache in
                            }
                            .resizable()
                            .placeholder {
                                ProgressView()
                                    .frame(width: 16,height: 16)
                                
                            }
                            .aspectRatio(contentMode: .fit)
                            .padding(18)
                        }
                    }
                }
                
                HStack(spacing: 5.0) {
                    Text("Ready with the pose?")
                        .font(.custom(CustomFontInter.Medium, size: 16))
                    
                    Button {
                        openCameraOption.toggle()
                    } label: {
                        Text("Take a selfie")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                            .foregroundColor(ThemeColor.pink)
                    }
                }
            }
            .padding(.horizontal,24)
            .frame(width: geo.size.width)
        }
    }

    
    var bottomView: some View {
        HStack {
            if viewModel.currentStep > 1 {
                
                Button{
                    if viewModel.currentStep > 1 {
                        viewModel.currentStep -= 1
                    }
                } label: {
                    RoundedRectangle(cornerRadius: 30).stroke(ThemeColor.pink,lineWidth: 1)
                        .frame(width: 60,height: 60)
                        .background(Image(systemName: "arrow.backward").foregroundColor(ThemeColor.pink))
                }
                Spacer()
                
            } else {
                Rectangle()
                    .fill(Color.clear)
                    .frame(width: 60,height: 60)
                Spacer()
            }
            
            VStack {
                Text("Step \(viewModel.currentStep) / \(viewModel.totalStep)")
                    .foregroundColor(ThemeColor.pink)
                    .font(.custom(CustomFontInter.Medium, size: 16))
                HStack {
                    ForEach(1...viewModel.totalStep,id: \.self) { index in
                        if index == viewModel.currentStep {
                            Capsule()
                                .fill(ThemeColor.pink)
                                .frame(width: 32,height: 8)
                        } else {
                            Circle()
                                .fill(ThemeColor.pink.opacity(0.3))
                                .frame(width: 8,height: 8)
                        }
                    }
                        
                }
                
            }
            
            Spacer()
            
            Button{
                if viewModel.currentStep < viewModel.totalStep {
                    if viewModel.currentStep == 1 {
                        if verifyFirstStep() {
                            UIApplication.shared.endEditing()
                            viewModel.addInterest()
                        } else {
                            viewModel.errorMessage = "Select atleast on interest."
                            viewModel.isFailed = true
                        }
                    } else if viewModel.currentStep == 2 {
                        if verifySecondStep() {
                            UIApplication.shared.endEditing()
                            viewModel.updateProfile(ethnicity: ethnicity, gender: gender, currentlyDo: currentJob, nationality: nationality)
                        } else {
                            viewModel.errorMessage = "Please filled all fields"
                            viewModel.isFailed = true
                        }
                    }
                } else if viewModel.currentStep == viewModel.totalStep {
                    guard let capturedImage = self.capturedImage else {return}
                    viewModel.uploadPoseProfileImage(image: capturedImage, id: "\(viewModel.randomPoseImage?.id ?? 0)")
                }
            } label: {
                Text(viewModel.currentStep == viewModel.totalStep ? "Finish" : "Next")
                    .font(.custom(CustomFontInter.SemiBold, size: 16))
                    .foregroundStyle(.white)
                    .frame(width: 171,height: 60)
                    //.background( viewModel.currentStep == viewModel.totalStep ? ThemeColor.pink : ThemeColor.gray)
                    .background {
                        if viewModel.currentStep == 1 && verifyFirstStep() {
                            ThemeColor.pink
                        } else if viewModel.currentStep == 2 && verifySecondStep() {
                            ThemeColor.pink
                        } else if (viewModel.currentStep == viewModel.totalStep) && self.capturedImage != nil {
                            ThemeColor.pink
                        } else {
                            ThemeColor.gray
                        }
                    }
                    .clipShape(Capsule())
            }
        }
        .padding(.horizontal,24)
    }
    
    func verifyFirstStep() -> Bool{
        return viewModel.selectedInterestTag.count > 0
    }
    
    func verifySecondStep() -> Bool{
        return !ethnicity.isEmpty && !gender.isEmpty && !currentJob.isEmpty && !nationality.isEmpty
    }
}

struct PostOnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        PostOnboardingView()
    }
}
