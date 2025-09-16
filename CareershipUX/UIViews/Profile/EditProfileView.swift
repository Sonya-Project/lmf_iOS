//
//  EditProfileView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 30/09/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct EditProfileView: View {
    @Environment (\.dismiss) var dismiss
    
    private var profile: UserProfileResponse
    
    @State private var name: String = ""
    @State private var aboutYou: String = ""
    @State private var ethnicity: String = ""
    @State private var gender: String = ""
    @State private var currentJob: String = ""
    @State private var nationality: String = ""
    @State private var twitter: String = ""
    @State private var instagram: String = ""
    @State private var linkedin: String = ""
    @State private var tiktok: String = ""
    @FocusState private var focus: Bool
    
    @GestureState private var interestTagGestureOffset: CGFloat = 0.0
    @GestureState private var otherQuestionGestureOffset: CGFloat = 0.0
    @ObservedObject  var viewModel: EditProfileViewModel
    
    private var ethnicities: [String] = []
    private var currentlyDo: [String] = []
    private var countries: [String] = []
    
    init(profile: UserProfileResponse) {
        self.profile = profile
        UITextView.appearance().backgroundColor = .clear
        self.viewModel = EditProfileViewModel(profile: profile)
    }
    
    
    init(profile: UserProfileResponse,questions: [String: String],ethnicities: [String], currentlyDo: [String], countries: [String]) {
        self.profile = profile
        self.ethnicities = ethnicities
        self.currentlyDo = currentlyDo
        self.countries = countries
        UITextView.appearance().backgroundColor = .clear
        self.viewModel = EditProfileViewModel(profile: profile)
        self.viewModel.addSelectedQuestion(questions: questions)
    }
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                headerView
                ScrollView {
                    VStack(spacing: 10) {
                        enterNameSection
                        enterAboutSection
                        interestTagSection
                        questionSection
                        socialSection
                        if viewModel.selectedQuestions.count > 0 {
                            otherQuestionBoxes
                        }
                        updateAddQuestionsButtonSection
                    }
                }
            }
            
            interestTagModal
            otherQuestionModal
                .navigationBarBackButtonHidden(true)
                .navigationBarHidden(true)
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
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .onAppear {
            UITextView.appearance().backgroundColor = .clear
            self.linkedin = profile.socialLinks?.linkedin ?? ""
            self.instagram = profile.socialLinks?.instagram ?? ""
            self.tiktok = profile.socialLinks?.tiktok ?? ""
            self.twitter = profile.socialLinks?.twitter ?? ""
        }
        .onReceive(viewModel.$isProfileUpdated) { success in
            if success {
                dismiss()
            }
        }
        
    }
    
    var headerView: some View {

        HStack(spacing: 23) {
            Button {
                dismiss()
            } label: {
                Image("Cross")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
                    .foregroundStyle(ThemeColor.blue)
            }
            
            Text("Edit Profile")
                .font(.custom(CustomFontInter.Bold, size: 18))
            
            Spacer()
        }
        .padding(.horizontal,24)
    }
    
    var enterNameSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Name")
                .font(.custom(CustomFontInter.Bold, size: 16))
            CustomTextFieldView(placeholder: "Your name", text: $name, keyboardType: .default)
                .onAppear {
                    name = profile.fullName ?? ""
                }
                .overlay {
                    Capsule().stroke(ThemeColor.lightBlue)
                }
        }
        .padding(.horizontal,24)
        .padding(.top,24)
    }
    
    var enterAboutSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("About You")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            TextEditor(text: $aboutYou)
                .onAppear {
                    aboutYou = profile.about ?? ""
                }
                .font(.custom(CustomFontInter.Regular, size: 15))
                .transparentScrolling()
                .padding()
                .frame(height: 126)
                .cornerRadius(28, corners: .allCorners)
                .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                .overlay {
                    RoundedRectangle(cornerRadius: 28)
                        .stroke(ThemeColor.lightBlue)
                }
            
        }
        .padding(.horizontal,24)
        .padding(.top,14)
    }
    
    var interestTagSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Your Interests")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                Spacer()
                Button {
                    viewModel.getInterestTags()
                } label: {
                    HStack {
                        Text("Edit")
                            .font(.custom(CustomFontInter.Bold, size: 13))
                            .foregroundColor(ThemeColor.blue)
                        
                        Image("Edit")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 10)
                            .foregroundStyle(ThemeColor.blue)
                    }
                }
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal,showsIndicators: false) {
                HStack(spacing: 5) {
                    ForEach(self.viewModel.profile.userInterestTags ?? [],id:\.self) { item in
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
                }
                .padding(.horizontal,24)
            }
            
        }
        .padding(.top,14)
    }
    
    var questionSection: some View {
        VStack(alignment: .leading,spacing: 20) {
//            PickerTextfield(title: "What is your ethnicity?", placeholder: "Choose ethnicity", pickerData: ethnicities, text: $ethnicity)
            
            PickerTextfield(title: "How do you identify?", placeholder: "Choose gender", pickerData: ["Male","Female","Prefer not to say","Non Binary","Other"], text: $gender)
                .onAppear {
                    gender = profile.gender ?? ""
                }
            
            PickerTextfield(title: "What do you currently do?", placeholder: "What do you currently do?", pickerData: currentlyDo, text: $currentJob)
                .onAppear {
                    currentJob = profile.currentlyDo ?? ""
                }
            
            PickerTextfield(title: "Where do you live?", placeholder: "Where do you live?", pickerData: countries, text: $nationality)
                .onAppear {
                    nationality = profile.nationality ?? ""
                }
        }
        .padding(.horizontal,24)
        .padding(.top,14)
    }
    
    var socialSection: some View {
        VStack(alignment: .leading,spacing: 20) {
            Text("Your Socials")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            SocialMediaEditView(image: "mdi_instagram", id: $instagram, placeholder: "Enter your Instagram ID")
            SocialMediaEditView(image: "mdi_linkedin", id: $linkedin, placeholder: "Enter your Linkedin ID")
            SocialMediaEditView(image: "iconoir_tiktok", id: $tiktok, placeholder: "Enter your Tiktok ID")
            SocialMediaEditView(image: "ri_twitter-line", id: $twitter, placeholder: "Enter your Twitter ID")
        }
        .padding(.horizontal,24)
        .padding(.top,14)
        .padding(.bottom, 20)
    }
    
    var otherQuestionBoxes: some View {
        VStack {
            ForEach(Array(viewModel.questionsString.enumerated()), id: \.0) { i, _ in
                HStack {
                    Text(viewModel.selectedQuestions[i].question ?? "")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .foregroundStyle(.black)
                    
                    Spacer()
                    Button {
                        viewModel.removeSelectedQuestion(viewModel.selectedQuestions[i])
                    } label: {
                        HStack {
                            Text("Remove")
                                .font(.custom(CustomFontInter.Bold, size: 13))
                                .foregroundStyle(ThemeColor.blue)
                            
                            Image("Cross")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 10,height: 10)
                                .foregroundStyle(ThemeColor.blue)
                        }
                    }
                }
                
                TextField("", text: $viewModel.questionsString[i])
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .font(.custom(CustomFontInter.Medium, size: 15))
                    .padding(.horizontal,28)
                    .focused($focus)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .keyboardType(.default)
                    .background(
                        Capsule()
                            .fill(focus ? Color.white : Color.white.opacity(0.6))
                    )
                    .overlay {
                        Capsule().stroke(ThemeColor.lightBlue)
                    }
            }
        }
        .padding(.horizontal,24)
        .padding(.bottom,40)
    }
    
    var updateAddQuestionsButtonSection: some View {
        VStack {
            Button {
                viewModel.getGeneralQuestions()
            } label: {
                HStack {
                    Image("carbon_add-filled")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24, height: 24)
                        .foregroundStyle(ThemeColor.blue)
                    
                    Text("Add Another Question")
                        .font(.custom(CustomFontInter.Bold, size: 15))
                        .foregroundStyle(ThemeColor.blue)
                }
                .frame(height: 60)
                .frame(maxWidth: .infinity)
                .overlay(
                    Capsule()
                        .stroke(ThemeColor.blue)
                )
            }
            
            Button {
                guard !name.isEmpty else {
                    viewModel.errorMessage = "Please enter full name"
                    viewModel.isFailed = true
                    return
                }
                
                guard !aboutYou.isEmpty else {
                    viewModel.errorMessage = "Please about yourself"
                    viewModel.isFailed = true
                    return
                }
                
                guard !currentlyDo.isEmpty else {
                    viewModel.errorMessage = "Please enter currenlty do"
                    viewModel.isFailed = true
                    return
                }
                
                guard !currentlyDo.isEmpty else {
                    viewModel.errorMessage = "Please enter currently live"
                    viewModel.isFailed = true
                    return
                }
                
                guard !currentlyDo.isEmpty else {
                    viewModel.errorMessage = "Please enter gender"
                    viewModel.isFailed = true
                    return
                }
                
                guard !instagram.isEmpty else {
                    viewModel.errorMessage = "Please enter Instagram Id"
                    viewModel.isFailed = true
                    return
                }
                
                guard !twitter.isEmpty else {
                    viewModel.errorMessage = "Please enter twitter Id"
                    viewModel.isFailed = true
                    return
                }
                
                guard !tiktok.isEmpty else {
                    viewModel.errorMessage = "Please enter tiktok Id"
                    viewModel.isFailed = true
                    return
                }
                
                guard !linkedin.isEmpty else {
                    viewModel.errorMessage = "Please enter linkedin Id"
                    viewModel.isFailed = true
                    return
                }
                
                if viewModel.selectedQuestions.count > 0 {
                    for (index,value) in viewModel.questionsString.enumerated() {
                        if value.isEmpty {
                            viewModel.errorMessage = "Please answer  \(self.viewModel.selectedQuestions[index].question ?? "")"
                            viewModel.isFailed = true
                            return
                        }
                    }
                }
                
                self.viewModel.makeUpdateRequest(name: name, gender: gender, aboutYou: aboutYou, currentlyDo: currentJob, nationality: nationality, instagram: instagram, tiktok: tiktok, twitter: twitter, linkedin: linkedin)
                
            } label: {
                Text("Update Profile")
            }
            .buttonStyle(PrimaryButton())
        }
        .padding(.horizontal,24)
    }
    
    var interestTagModal: some View {
        ZStack {
            
            if viewModel.interestTagOffset != 0 {
                Color.gray
                    .opacity((-viewModel.interestTagOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack {
                        Text("Pick your Interests")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .padding(.top, 30)
                        
                        VStack(alignment: .leading) {
                            ForEach(viewModel.interestTagsList,id:\.self) { row in
                                
                                HStack {
                                    ForEach(row,id:\.self) { item in
                                        Button {
                                            viewModel.addRemoveInterestTag(tag: item)
                                        } label: {
                                            TagView(tag: item)
                                        }
                                    }
                                }
                                .frame(maxWidth: .infinity,alignment: .leading)
                                
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top,20)
                        .padding(.bottom,30)
                        
                        
                        Button{
                            viewModel.removeAllTags()
                            withAnimation {
                                viewModel.interestTagOffset = 0.0
                            }
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        
                        Button{
                            viewModel.addInterest()
                        } label: {
                            Text("Save")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                        
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,20)
                }
                .offset(y: height + 44)
                .offset(y: -viewModel.interestTagOffset > 0 ? -viewModel.interestTagOffset <= (height) ?  viewModel.interestTagOffset : -(height) : 0)
                .background {
                    RoundedRectangle(cornerRadius: 16).fill(ThemeColor.background)
                        .shadow(color: .black, radius: 4,y:-4)
                        .offset(y: height + 44)
                }
                .gesture(DragGesture().updating($interestTagGestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    DispatchQueue.main.async {
                        viewModel.interestTagOffset = interestTagGestureOffset + viewModel.interestTagLastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            viewModel.interestTagOffset = 0
                        } else if y < -100 {
                            viewModel.interestTagOffset = viewModel.interestTagLastOffset
                        } else if y < 100 {
                            viewModel.removeAllTags()
                            viewModel.interestTagOffset = -viewModel.interestTagLastOffset
                        }
                        viewModel.interestTagLastOffset = viewModel.interestTagOffset
                    }
                }))
            }
        }
    }
    
    var otherQuestionModal: some View {
        ZStack {
            if viewModel.otherQuestionOffset != 0 {
                Color.gray
                    .opacity((-viewModel.otherQuestionOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack {
                        Text("Select a question to add to your profile")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                            .foregroundStyle(.black)
                            .frame(maxWidth: .infinity,alignment: .leading)
                            .padding(.top, 30)
                        
                        ScrollView(.vertical) {
                            VStack(alignment: .leading,spacing: 1) {
                                ForEach(viewModel.questions,id:\.self) { question in
                                    Button{
                                        viewModel.addRemoveSelectedQuestion(question)
                                    } label: {
                                        HStack(spacing: 9) {
                                            Image(question.isSelected ? "Selected" : "UnSelected")
                                                .resizable()
                                                .frame(width: 14,height: 14)
                                                .foregroundStyle(ThemeColor.blue)
                                            
                                            Text(question.question ?? "")
                                                .font(.custom(CustomFontInter.Medium, size: 15))
                                                .foregroundColor(.black)
                                                .multilineTextAlignment(.leading)
                                        }
                                        .padding(.horizontal,16)
                                        .frame(maxWidth: .infinity,alignment: .leading)
                                        .frame(height: 60)
                                        .background(ThemeColor.lightBlue)
                                        
                                    }
                                    
                                }
                            }
                            .cornerRadius(10, corners: .allCorners)
                            .frame(maxWidth: .infinity)
                            .padding(.top,20)
                            .padding(.bottom,30)
                        }
                        
                        
                        Spacer()
                        
                        Button{
                            withAnimation {
                                self.viewModel.otherQuestionOffset = 0.0
                            }
                        } label: {
                            Text("Done")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,20)
                    .padding(.bottom,44)
                }
                .offset(y: height + 44)
                .offset(y: -viewModel.otherQuestionOffset > 0 ? -viewModel.otherQuestionOffset <= (height) ?  viewModel.otherQuestionOffset : -(height) : 0)
                .gesture(DragGesture().updating($otherQuestionGestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    DispatchQueue.main.async {
                        viewModel.otherQuestionOffset = otherQuestionGestureOffset + viewModel.otherQuestionLastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            viewModel.otherQuestionOffset = 0
                        } else if y < -100 {
                            viewModel.otherQuestionOffset = viewModel.otherQuestionLastOffset
                        } else if y < 100 {
                            viewModel.otherQuestionOffset = -viewModel.otherQuestionLastOffset
                        }
                        viewModel.otherQuestionLastOffset = viewModel.otherQuestionOffset
                    }
                }))
            }
        }
    }
}

#Preview {
    EditProfileView(profile: UserProfileResponse())
}


struct TagView: View {
    @State var tag: InterestTag
    var body: some View {
        HStack(spacing: 10) {
            AsyncImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(tag.image ?? "")")){ image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 17,height: 17)
                    .foregroundColor(tag.isSelected ? .white : .black)
            } placeholder: {
                ProgressView()
                    .frame(width: 16,height: 16)
            }
            
            Text(tag.name ?? "-")
                .lineLimit(1)
                .font(.custom(CustomFontInter.Medium, size: 14))
                .foregroundColor(tag.isSelected ? .white : .black)
        }
        .padding(.horizontal,28)
        .padding(.vertical,16)
        .background(Capsule().stroke(tag.isSelected ? ThemeColor.blue : Color(UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)),lineWidth: 1))
        .background(Capsule().fill(tag.isSelected ? ThemeColor.blue : Color.white))
    }
}




/*
 struct EditProfileView: View {
     
     @Environment(\.dismiss) var dismiss
     
     @State var name: String = ""
     @State var aboutYou: String = ""
     @State var currentlyDo: String = ""
     @State var nationality: String = ""
     
     @State var facebook: String = ""
     @State var instagram: String = ""
     @State var linkedin: String = ""
     @State var tiktok: String = ""
     
     @State var genderSelectedIndex: Int = -1
     let genders: [String] = ["Male","Female","Prefer not to say","Non Binary","Other"]
     @State var gender: String = ""
     
     var profile: UserProfileResponse
     var profileInterest: [ProfileUserInterestTag] = []

     
     @StateObject  var viewModel = EditProfileViewModel()
     
     
     var body: some View {
         ZStack {
             
             ThemeColor.background
                 .ignoresSafeArea()
             VStack(spacing: 0) {
                 
                 navBarView
                     .padding(.horizontal,24)
                     .padding(.bottom,24)
                 
                 ScrollView(.vertical) {
                     VStack {
                         VStack(spacing: 10) {
                             Text("Your Name")
                                 .font(.custom(CustomFontInter.Medium, size: 16))
                                 .frame(maxWidth: .infinity,alignment: .leading)
                             
                             CustomTextFieldView(placeholder: "Your Name", text: $name, keyboardType: .default)
                                 .onAppear(perform: {
                                     self.name = profile.fullName ?? "-"
                                 })
                                 .overlay {
                                     Capsule().stroke(ThemeColor.lightBlue)
                                 }
                         }
                         .padding(.horizontal,24)
                         
                         VStack(spacing: 10) {
                             Text("About You")
                                 .font(.custom(CustomFontInter.Medium, size: 16))
                                 .frame(maxWidth: .infinity,alignment: .leading)
                             ZStack {
                                 TextEditor(text: $aboutYou)
                                     .onAppear(perform: {
                                         self.aboutYou = profile.about ?? "-"
                                     })
                                     
                             }
                             .frame(height: 126)
                             .font(.custom(CustomFontInter.Regular, size: 15))
                             .cornerRadius(28, corners: .allCorners)
                             .background(RoundedRectangle(cornerRadius: 28.0).fill(Color("background_text")))
                             .overlay {
                                 RoundedRectangle(cornerRadius: 28.0).stroke(ThemeColor.lightBlue)
                             }
                         }
                         .padding(.horizontal,24)
                         
                         VStack(spacing: 10) {
                             HStack {
                                 Text("Your Interests")
                                     .font(.custom(CustomFontInter.Medium, size: 16))
                                 
                                 Spacer()
                                 
                                 Button {
                                     viewModel.getInterestTags { isCompleted in
                                         withAnimation(.easeInOut(duration: 0.3)) {
                                             self.viewModel.openInterestTagModal = true
                                         }
                                     }
                                    
                                 } label: {
                                     HStack {
                                         Text("Edit")
                                             .font(.custom(CustomFontInter.Bold, size: 13))
                                             .foregroundColor(ThemeColor.blue)
                                         
                                         Image("Edit")
                                             .resizable()
                                             .aspectRatio(contentMode: .fit)
                                             .frame(height: 10)
                                     }
                                 }
                             }
                             .padding(.horizontal,24)
                             
                             ScrollView(.horizontal,showsIndicators: false) {
                                 HStack(spacing: 5) {
                                     ForEach(profileInterest,id:\.self) { item in
                                         HStack(spacing: 10) {
                                             AsyncImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(item.interestTag?.image ?? "")")){ image in
                                                 image.resizable()
                                                     .aspectRatio(contentMode: .fit)
                                                     .frame(width: 16,height: 16)
                                                     .foregroundColor(.white)
                                             } placeholder: {
                                                 ProgressView()
                                                     .frame(width: 16,height: 16)
                                             }
                                             
                                             
                                             Text(item.interestTag?.name ?? "-")
                                                 .font(.custom(CustomFontInter.Medium, size: 14))
                                                 .foregroundStyle(.white)
                                         }
                                         .padding(.horizontal,20)
                                         .padding(.vertical,16)
                                         .background {
                                             Capsule()
                                                 .fill(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 1)))
                                         }
                                     }
                                 }
                                 .padding(.horizontal,24)
                             }
                             
                             VStack(spacing: 10) {
                                 Text("What do you currently do?")
                                     .font(.custom(CustomFontInter.Medium, size: 16))
                                     .frame(maxWidth: .infinity,alignment: .leading)
                                 
                                 CustomTextFieldView(placeholder: "What do you currently do?", text: $currentlyDo, keyboardType: .default)
                                     .onAppear{
                                         self.currentlyDo = profile.currentlyDo ?? "-"
                                     }
                                     .overlay {
                                         Capsule().stroke(ThemeColor.lightBlue)
                                     }
                             }
                             .padding(.horizontal,24)
                             
                             VStack(spacing: 10) {
                                 Text("Where do you currently live?")
                                     .font(.custom(CustomFontInter.Medium, size: 16))
                                     .frame(maxWidth: .infinity,alignment: .leading)
                                 
                                 CustomTextFieldView(placeholder: "Where do you currently live?", text: $nationality, keyboardType: .default)
                                     .onAppear{
                                         self.nationality = profile.nationality ?? "-"
                                     }
                                     .overlay {
                                         Capsule().stroke(ThemeColor.lightBlue)
                                     }
                             }
                             .padding(.horizontal,24)
                             
                             VStack(spacing: 10) {
                                 Text("How do you identify?")
                                     .font(.custom(CustomFontInter.Medium, size: 16))
                                     .frame(maxWidth: .infinity,alignment: .leading)
                                 PickerTextFieldRepresentable(placeholder: "How do you identify?", pickerData: genders, text: $gender, selectedPickerIndex: $genderSelectedIndex)
                                     .onAppear {
                                         self.gender = profile.gender ?? "-"
                                     }
                                     .frame(maxWidth: .infinity)
                                     .frame(height: 60)
                                     .padding(.horizontal,24)
                                     .background(Capsule().stroke(Color(UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)),lineWidth: 1))
                                     .background(Capsule().fill(Color(UIColor(red: 1, green: 1, blue: 1, alpha: 0.6))))
                                     .overlay(alignment: .trailing) {
                                         Image("ArrowDown")
                                             .padding(.trailing,24)
                                         
                                     }
                             }
                             .padding(.horizontal,24)
                             
                             
                             
                             VStack(spacing: 10) {
                                 Text("Your Socials")
                                     .font(.custom(CustomFontInter.Medium, size: 16))
                                     .frame(maxWidth: .infinity,alignment: .leading)
                                 
                                 SocialMediaEditView(image: "mdi_instagram", id: $instagram)
                                 SocialMediaEditView(image: "mdi_linkedin", id: $linkedin)
                                 SocialMediaEditView(image: "iconoir_tiktok", id: $tiktok)
                                 SocialMediaEditView(image: "ri_twitter-line", id: $facebook)
                             }
                             .padding(.horizontal,24)
                             
                             if viewModel.selectedQuestions.count > 0 {
                                 
                                 VStack {
                                     ForEach(0..<viewModel.selectedQuestions.count,id:\.self) { index in
                                         HStack {
                                             Text(viewModel.selectedQuestions[index].question ?? "")
                                                 .font(.custom(CustomFontInter.Bold, size: 16))
                                                 .foregroundStyle(.black)
                                             
                                             Spacer()
                                             Button {
                                                 viewModel.removeSelectedQuestion(index)
                                             } label: {
                                                 HStack {
                                                     Text("Remove")
                                                         .font(.custom(CustomFontInter.Bold, size: 13))
                                                         .foregroundStyle(ThemeColor.blue)
                                                     
                                                     Image("Cross")
                                                         .resizable()
                                                         .aspectRatio(contentMode: .fit)
                                                         .frame(width: 10,height: 10)
                                                 }
                                             }
                                             
                                         }
                                         
                                         CustomTextFieldView(placeholder: "", text: $viewModel.questionsString[index], keyboardType: .default)
                                             .overlay {
                                                 Capsule().stroke(ThemeColor.lightBlue)
                                             }
                                     }
                                 }
                                 .padding(.horizontal,24)
                                 .padding(.bottom,40)
                                 
                             }
                             
                             
                             VStack {
                                 Button {
                                     viewModel.getGeneralQuestions { isCompleted in
                                         withAnimation(.easeInOut(duration: 0.3)) {
                                             self.viewModel.openQuestionsModal = true
                                         }
                                     }
                                 } label: {
                                     HStack {
                                         Image("carbon_add-filled")
                                             .resizable()
                                             .aspectRatio(contentMode: .fit)
                                             .frame(width: 24, height: 24)
                                         
                                         Text("Add Another Question")
                                             .font(.custom(CustomFontInter.Bold, size: 15))
                                             .foregroundStyle(ThemeColor.blue)
                                     }
                                     .frame(height: 60)
                                     .frame(maxWidth: .infinity)
                                     .overlay(
                                         Capsule()
                                             .stroke(ThemeColor.blue)
                                     )
                                 }
                                 
                                 
                                 
                                 Button {
                                     
                                     guard !name.isEmpty else {
                                         viewModel.errorMessage = "Please enter full name"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !aboutYou.isEmpty else {
                                         viewModel.errorMessage = "Please about yourself"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !currentlyDo.isEmpty else {
                                         viewModel.errorMessage = "Please enter currenlty do"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !currentlyDo.isEmpty else {
                                         viewModel.errorMessage = "Please enter currently live"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !currentlyDo.isEmpty else {
                                         viewModel.errorMessage = "Please enter gender"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !instagram.isEmpty else {
                                         viewModel.errorMessage = "Please enter Instagram Id"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !facebook.isEmpty else {
                                         viewModel.errorMessage = "Please enter facebook Id"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !tiktok.isEmpty else {
                                         viewModel.errorMessage = "Please enter tiktok Id"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     guard !linkedin.isEmpty else {
                                         viewModel.errorMessage = "Please enter linkedin Id"
                                         viewModel.isFailed = true
                                         return
                                     }
                                     
                                     if viewModel.selectedQuestions.count > 0 {
                                         for i in viewModel.questionsString {
                                             if i.isEmpty {
                                                 viewModel.errorMessage = "Please answer general question"
                                                 viewModel.isFailed = true
                                                 return
                                             }
                                         }
                                     }
                                     
                                     var gen: String = "other"
                                     switch gender {
                                     case "Male":
                                         gen = "male"
                                     case "Female":
                                         gen = "female"
                                     case "Prefer not to say":
                                         gen = "prefer_not_to_say"
                                     case "Non Binary":
                                         gen = "non_binary"
                                     default:
                                         gen = "other"
                                     }
                                     let social = SocialLinks(instagram: instagram, tiktok: tiktok, facebook: facebook, linkedin: linkedin)
                                     guard let modelData = try? JSONEncoder().encode(social) else { return }
                                      let socialJson = String(data: modelData, encoding: String.Encoding.utf8)
                                     
                                     
                                     var dict: [String: Any] = [:]
                                     for index in 0..<viewModel.selectedQuestions.count {
                                         if let question = viewModel.selectedQuestions[index].question {
                                             let ans = viewModel.questionsString[index]
                                             dict[question] = viewModel.questionsString[index]
                                         }
                                     }
                                     
                                     if let data = try? JSONSerialization.data(withJSONObject: dict, options: .prettyPrinted) {
                                         
                                         let questionJSONStr = String(data: data,encoding: .utf8) ?? ""
                                         let profile = ProfileUpdateRequestModel(fullName: name, about: aboutYou, gender: gen, currentlyDo: currentlyDo, nationality: nationality, socialLinks: socialJson ?? "", otherQuestionAnswer: questionJSONStr)
                                         
                                         viewModel.updateProfile(profile: profile) { isCompleted in
                                             if isCompleted {
                                                 dismiss()
                                             }
                                         }
                                     }


                                 } label: {
                                     Text("Update Profile")
                                 }
                                 .buttonStyle(PrimaryButton())
                             }
                             .padding(.horizontal,24)
                         }
                     }
                 }
             }
             
             if viewModel.openInterestTagModal {
                 Color(uiColor: UIColor(red: 217/255, green: 217/255, blue: 217/255, alpha: 0.7))
                     .ignoresSafeArea()
             }
             
             ZStack(alignment: .bottom) {
                 VStack {
                     
                     Text("Pick your Interests")
                         .font(.custom(CustomFontInter.Bold, size: 16))
                         .foregroundStyle(.black)
                         .frame(maxWidth: .infinity,alignment: .leading)
                         .padding(.top, 30)
                     
                     
                     VStack(alignment: .leading) {
                         ForEach(viewModel.interestTagsList,id:\.self) { row in
                             
                             HStack {
                                 ForEach(row,id:\.self) { item in
                                     Button {
                                         viewModel.addRemoveInterestTag(tag: item)
                                     } label: {
                                         TagView(tag: item)
                                     }
                                 }
                             }
                             .frame(maxWidth: .infinity,alignment: .leading)
                             
                         }
                     }
                     .frame(maxWidth: .infinity)
                     .padding(.top,20)
                     .padding(.bottom,30)
                     
                     
                     Button{
                         withAnimation(.easeInOut(duration: 0.3)) {
                             self.viewModel.openInterestTagModal = false
                         }
                     } label: {
                         Text("Cancel")
                     }
                     .buttonStyle(SecondryButton())
                     
                     Button{
                         viewModel.addInterest { completed in
                             withAnimation(.easeInOut(duration: 0.3)) {
                                 self.viewModel.openInterestTagModal = false
                             }
                         }
                     } label: {
                         Text("Save")
                     }
                     .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                 }
                 .padding(.horizontal,24)
                 .padding(.bottom,44)
                 .background(Color.white)
                 .cornerRadius(12, corners: [.topLeft, .topRight])
                 
             }
             .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .bottom)
             .background(Color.clear)
             .ignoresSafeArea()
             .offset(y: viewModel.openInterestTagModal ? 0 : 2000)
             
             
             questionsView
             
             
         }
         .onTapGesture {
             UIApplication.shared.endEditing()
         }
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
             self.linkedin = profile.socialLinks?.linkedin ?? ""
             self.instagram = profile.socialLinks?.instagram ?? ""
             self.tiktok = profile.socialLinks?.tiktok ?? ""
             self.facebook = profile.socialLinks?.facebook ?? ""
         }
     }
     
     var navBarView: some View {
         HStack {
             Button {
                 dismiss()
             } label: {
                 Image("Cross")
                     .resizable()
                     .aspectRatio(contentMode: .fit)
                     .frame(width: 23,height: 23)
             }
             
             Text("Edit Profile")
                 .font(.custom(CustomFontInter.Medium, size: 18))
             
             Spacer()
         }
     }
     
     var questionsView: some View {
         ZStack {
             if viewModel.openQuestionsModal {
                 Color(uiColor: UIColor(red: 217/255, green: 217/255, blue: 217/255, alpha: 0.7))
                     .ignoresSafeArea()
             }
             
             ZStack(alignment: .bottom) {
                 VStack {
                     Text("Pick your Interests")
                         .font(.custom(CustomFontInter.Bold, size: 16))
                         .foregroundStyle(.black)
                         .frame(maxWidth: .infinity,alignment: .leading)
                         .padding(.top, 30)
                     ScrollView(.vertical) {
                         VStack(alignment: .leading,spacing: 1) {
                             ForEach(viewModel.questions,id:\.self) { question in
                                 Button{
                                     viewModel.addRemoveSelectedQuestion(question)
                                 } label: {
                                     Text(question.question ?? "")
                                         .font(.custom(CustomFontInter.Medium, size: 15))
                                         .frame(maxWidth: .infinity)
                                         .frame(height: 60)
                                         .background(question.isSelected ? ThemeColor.blue : ThemeColor.lightBlue)
                                         .foregroundColor(.black)
                                     
                                 }
                                 
                             }
                         }
                         .cornerRadius(10, corners: .allCorners)
                         .frame(maxWidth: .infinity)
                         .padding(.top,20)
                         .padding(.bottom,30)
                     }
                     .frame(height: (viewModel.questions.count <= 6) ? CGFloat(60 * viewModel.questions.count) : CGFloat(60 * 6))
                     
                     
                     Button{
                         withAnimation(.easeInOut(duration: 0.3)) {
                             self.viewModel.openQuestionsModal = false
                         }
                     } label: {
                         Text("Cancel")
                     }
                     .buttonStyle(SecondryButton())
                 }
                 .padding(.horizontal,24)
                 .padding(.bottom,44)
                 .background(Color.white)
                 .cornerRadius(12, corners: [.topLeft, .topRight])
             }
             .frame(maxWidth: .infinity,maxHeight: .infinity,alignment: .bottom)
             .background(Color.clear)
             .ignoresSafeArea()
             .offset(y: viewModel.openQuestionsModal ? 0 : 2000)
         }
     }
 }
 */
