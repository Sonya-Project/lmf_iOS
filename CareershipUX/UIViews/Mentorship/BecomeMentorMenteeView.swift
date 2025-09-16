//
//  BecomeMentorMenteeView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 01/11/2023.
//

import SwiftUI

struct BecomeMentorMenteeView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject var viewModel = BecomeMentorMenteeViewModel()
    
    @State private var firstPicker: String = ""
    @State var isMentor: Bool = true
    
    @State var ethnicity: String = ""
    @State var identify: String = ""
    @State var currentlyDo: String = ""
    @State var country: String = ""
    @State var linkedinURL: String = ""
    @State var industry: String = ""
    @State var support: String = ""
    @State var currentlyWork: String = ""
    @State var program: String = ""
    @State var index: Int = -1
    @State var text: String = ""
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                topView
                ScrollView(.vertical) {
                    VStack(spacing: 20) {
                        VStack(spacing: 10) {
                            Text("What do you want to sign up for?")
                                .font(.custom(CustomFontInter.Bold, size: 16))
                                .frame(maxWidth: .infinity,alignment: .leading)
                            HStack {
                                RadioSelectionButtonView(title: "Become a mentee", isSelected: !$isMentor)
                                Spacer()
                                RadioSelectionButtonView(title: "Become a mentor", isSelected: $isMentor)
                            }
                            .padding(.vertical,10)
                        }
                        if self.viewModel.countries.count > 0 {
                            menteeMentorQuestion
                        }
                        
                        Button {
                            postMentorMenteeForm()
                        } label: {
                            Text(isMentor ? "Become a mentor" : "Become a mentee")
                        }
                        .buttonStyle(PrimaryButton())
                    }
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                Spacer()
            }
            .frame(width: UIScreen.main.bounds.width)
            .navigationBarBackButtonHidden()
        }
        .onReceive(viewModel.$mentorRequested) { success in
            if success {
                dismiss()
            }
        }
        .onReceive(viewModel.$menteeRequested) { success in
            if success {
                dismiss()
            }
        }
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
        .onAppear {
            self.viewModel.getCountries()
        }
    }
    
    var topView: some View {
        Text("Mentorship")
            .font(.custom(CustomFontInter.Bold, size: 24))
            .frame(maxWidth: .infinity)
            .overlay(alignment: .leading) {
                Button {
                    UIApplication.shared.endEditing()
                    dismiss()
                } label: {
                    Image("BackArrow")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 21)
                }
            }
            .padding(.horizontal,24)
    }
    
    var menteeMentorQuestion: some View {
        VStack(spacing: 20) {
            MentorMenteeQuestionView(title: "How do you identify (heritage/ethnicity) *",
                            placeholder: "Select an option",
                            pickerData: [
                                "White (Eg: German, Irish, English, Italian, Polish, French, etc)",
                                "Hispanic, Latino or Spanish origin (Eg: Mexican or Mexican American, Puerto Rican, Cuban,Salvadoran, Dominican, Colombian, etc)",
                                "Black or African (Eg: African American, Jamaican, Haitian, Nigerian, Ethiopian, Somalian, etc)",
                                "Asian (Eg: Chinese, Filipino, Asian Indian, Pakistani, Vietnamese, Korean, Japanese, etc)",
                                "Middle Eastern or North African (Eg: Lebanese, Iranian, Egyptian, Syrian, Moroccan, Algerian, etc)",
                                "Native Hawaiian or Other Pacific Islander (Eg: Native Hawaiian, Samoan, Chamorro, Tongan, Fijian, etc)",
                                "Mixed or dual heritage",
                                "Some other race, ethnicity or origin",
                                "Prefer not to say",
                                "Other"
                            ],
                            text: $ethnicity)
            
            MentorMenteeQuestionView(title: "How do you identify? *",
                            placeholder: "Select an option",
                            pickerData: [
                                "Female",
                                "Male",
                                "Non Binary",
                                "Gender Fluid",
                                "Other"
                            ],
                            text: $identify)
            MentorMenteeQuestionView(title: "What do you currently do? *",
                            placeholder: "Select an option",
                            pickerData: [
                                "Work",
                                "Study",
                                "Looking for a job",
                                "In between jobs",
                                "Run my own business",
                                "Unemployed",
                                "Other"
                            ],
                            text: $currentlyDo)
            MentorMenteeQuestionView(title: "Select Country *",
                            placeholder: "Select an option",
                            pickerData: self.viewModel.countries,
                            text: $country)
            socialMediaTextView
            MentorMenteeQuestionView(title: "What industry do you have (the most) experience in? *",
                            placeholder: "Select an option",
                            pickerData: [
                                "Marketing",
                                "Technology",
                                "Digital",
                                "Entrepreneurship/Business",
                                "Creative",
                                "Media/Arts",
                                "Politics",
                                "Banking/Finance",
                                "Law",
                                "Education",
                                "Social charity/Enterprise",
                                "Academia",
                                "Wellness/Health",
                                "Coaching",
                                "Consultancy",
                                "Fashion/Lifestyle/Beauty",
                                "Data",
                                "Accounting",
                                "Other"
                            ],
                            text: $industry)
            MentorMenteeQuestionView(title: isMentor ? "What is the one thing you are able to support us with? *" : "What is the one thing you would like to have support with? *",
                            placeholder: "Select an option",
                            pickerData: [
                                "Public Speaking",
                                "Overall Confidence",
                                "Entering the Workplace",
                                "Interview Skills and CV Best Practice",
                                "Navigating the Workplace",
                                "Applying for your Next Role",
                                "Changing Industry",
                                "Industry Knowledge",
                                "Starting a Business",
                                "Other"
                            ],
                            text: $support)
            VStack(alignment: .leading,spacing: 10) {
                HStack {
                    Text("Where do you currently work/study (please mention role + company/school)? *")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                
                TextField("Type here (Write N/A it not applicable)", text: $currentlyWork)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .font(.custom(CustomFontInter.Medium, size: 15))
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal,16)
                    .padding(.vertical,18)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.6))
                            .background(
                                Capsule()
                                .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)))
                            )
                    )
            }
            VStack(alignment: .leading,spacing: 10) {
                HStack {
                    Text("How did you find out about this programme?")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                
                TextField("Type here (Help our marketing and comms)", text: $program)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .font(.custom(CustomFontInter.Medium, size: 15))
                    .frame(maxWidth: .infinity,alignment: .leading)
                    .padding(.horizontal,16)
                    .padding(.vertical,18)
                    .background(
                        Capsule()
                            .fill(.white.opacity(0.6))
                            .background(
                                Capsule()
                                .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)))
                            )
                    )
            }
        }
        .frame(width: UIScreen.main.bounds.width - 48)
    }
    
    var socialMediaTextView: some View {
        VStack(alignment: .leading,spacing: 10) {
            HStack {
                Text("Linkedin Profile")
                    .font(.custom(CustomFontInter.Bold, size: 16))
            }
            .frame(maxWidth: .infinity,alignment: .leading)
            
            TextField("Please share your Linkedin URL", text: $linkedinURL)
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .font(.custom(CustomFontInter.Medium, size: 15))
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.horizontal,16)
                .padding(.vertical,18)
                .background(
                    Capsule()
                        .fill(.white.opacity(0.6))
                        .background(
                            Capsule()
                            .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)))
                        )
                )
        }
    }
    
    func postMentorMenteeForm() {
        if self.isMentor {
            let param = [
                "full_name":profile.profile?.fullName ?? "",
                "email":profile.profile?.email ?? "",
                "ethnicity":self.ethnicity,
                "identify":self.identify,
                "currently_do":self.currentlyDo,
                "country":self.country,
                "linked_url":self.linkedinURL,
                "experience":self.industry,
                "support":self.support,
                "currently_work":self.currentlyWork,
                "programme":self.program,
                "status":"approve",
            ]
            self.viewModel.addMentorMenteeForm(isMentor: true, param: param)
        } else {
            let param = [
                "full_name":profile.profile?.fullName ?? "",
                "email":profile.profile?.email ?? "",
                "ethnicity":self.ethnicity,
                "identify":self.identify,
                "currently_do":self.currentlyDo,
                "country":self.country,
                "linked_url":self.linkedinURL,
                "industry":self.industry,
                "support":self.support,
                "currently_work":self.currentlyWork,
                "programme":self.program,
                "status":"approve",
            ]
            self.viewModel.addMentorMenteeForm(isMentor: false, param: param)
        }
    }
}

//#Preview {
//    BecomeMentorMenteeView()
//}


struct RadioSelectionButtonView: View {
    var title: String
    @Binding var isSelected: Bool
    var body: some View {
        Button {
            isSelected.toggle()
        } label: {
            HStack(spacing: 10) {
                Image(isSelected ? "icon_radio_on" : "icon_radio_off")
                    .resizable()
                    .frame(width: 16,height: 16)
                
                Text(title)
                    .font(.custom(CustomFontInter.Medium, size: 15))
                    .foregroundColor(.black)
            }
        }
    }
}

extension Binding where Value == Bool {
    static prefix func !(_ lhs: Binding<Bool>) -> Binding<Bool> {
        return Binding<Bool>(get:{ !lhs.wrappedValue },
                             set: { lhs.wrappedValue = !$0})
    }
}

struct MentorMenteeQuestionView: View {
    var title: String
    var placeholder: String
    let pickerData: [String]
    
    @Binding var text: String
    @State private var index: Int = 0
    
    var body: some View {
        VStack(alignment: .leading,spacing: 10) {
            HStack {
                Text(title)
                    .font(.custom(CustomFontInter.Bold, size: 16))
            }
            .frame(maxWidth: .infinity,alignment: .leading)
            
            PickerTextFieldRepresentable(placeholder: placeholder, pickerData: pickerData, text: $text, selectedPickerIndex: $index)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .padding(.horizontal,24)
                .frame(width: UIScreen.main.bounds.width - 48)
                .background(Capsule().stroke(Color(UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)),lineWidth: 1))
                .background(Capsule().fill(Color(UIColor(red: 1, green: 1, blue: 1, alpha: 0.6))))
                .overlay(alignment: .trailing) {
                    Image("ArrowDown")
                        .padding(.trailing,24)
                        
                }
                .frame(width: UIScreen.main.bounds.width - 48)
        }
        .frame(width: UIScreen.main.bounds.width - 48)
    }
}
