//
//  MentoringFormAbout.swift
//  CareershipUX
//
//  Created by Apple on 05/09/2022.
//

import SwiftUI

struct MentoringFormAbout: View {
    
    @State var selectedText = ""

    
    @State var tabbar1 = false
    @State var tabbar2 = false
    @State var tabbar3 = false
    @State var tabbar4 = false
    @State var tabbar5 = false
    @State var tabbar6 = false
    @State var tabbar7 = false
    @State var tabbar8 = false
    @State var tabbar9 = false
    @State var tabbar10 = false
    @State var gtoNext = false
    @Binding var goToNext : Bool
    
    
    @State var showAlert = false
    @State var alertTxt = ""
    
    @AppStorage("user_info") var appSotargeUserInfo : Data = Data()
    var userInfor = User()
    
    
    func callValsFOrUserEmail()->String{
        guard let valFrom = try? JSONDecoder().decode(User.self, from: appSotargeUserInfo) else {return ""}
    
        return valFrom.email ?? ""
        
    }
    
    func callValsFOrUserName()->String{
        guard let valFrom = try? JSONDecoder().decode(User.self, from: appSotargeUserInfo) else {return ""}
   
        return valFrom.full_name ?? ""
        
    }
    
    var body: some View {
        
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Mentoring Programme"))
      
            ScrollView{
                
                
                Text("About")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
              // callValsFOrUserName()
              //  callValsFOrUserEmail()
                
                CustomLabelView.init(titleText:callValsFOrUserName())
                    .disabled(true)
                
                CustomLabelView.init(titleText: callValsFOrUserEmail())
                    .disabled(true)
                
                Text("How do you identify (heritage/ethnicity) *")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                    .padding(.top,5)
            
                VStack{
                    Group{
                        
                       
                        OptionSelected.init(txt: Binding.constant("White (Eg: German, Irish, English, Italian, Polish, French, etc)"), isSelected:$tabbar1)
                            .onTapGesture {
                                selectedText = "White (Eg: German, Irish, English, Italian, Polish, French, etc)"
                                
                                tabbar1 = true
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                               
                            }
                        
                    
                    OptionSelected.init(txt: Binding.constant("Hispanic, Latino or Spanish origin (Eg: Mexican or Mexican American, Puerto Rican, Cuban,Salvadoran, Dominican, Colombian, etc)"), isSelected:$tabbar2)
                            .onTapGesture {
                                selectedText = "Hispanic, Latino or Spanish origin (Eg: Mexican or Mexican American, Puerto Rican, Cuban,Salvadoran, Dominican, Colombian, etc)"
                                tabbar1 = false
                                tabbar2 = true
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Black or African (Eg: African American, Jamaican, Haitian, Nigerian, Ethiopian, Somalian, etc)"), isSelected:$tabbar3)
                            .onTapGesture {
                                selectedText = "Black or African (Eg: African American, Jamaican, Haitian, Nigerian, Ethiopian, Somalian, etc)"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = true
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Asian (Eg: Chinese, Filipino, Asian Indian, Pakistani, Vietnamese, Korean, Japanese, etc)"), isSelected:$tabbar4)
                            .onTapGesture {
                                selectedText = "Asian (Eg: Chinese, Filipino, Asian Indian, Pakistani, Vietnamese, Korean, Japanese, etc)"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = true
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Middle Eastern or North African (Eg: Lebanese, Iranian, Egyptian, Syrian, Moroccan, Algerian, etc)"), isSelected:$tabbar5)
                            .onTapGesture {
                                selectedText = "Middle Eastern or North African (Eg: Lebanese, Iranian, Egyptian, Syrian, Moroccan, Algerian, etc)"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = true
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Native Hawaiian or Other Pacific Islander (Eg: Native Hawaiian, Samoan, Chamorro, Tongan, Fijian, etc)"), isSelected: $tabbar6)
                            .onTapGesture {
                                selectedText = "Native Hawaiian or Other Pacific Islander (Eg: Native Hawaiian, Samoan, Chamorro, Tongan, Fijian, etc)"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = true
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Mixed or dual heritage"), isSelected:$tabbar7)
                            .onTapGesture {
                                selectedText = "Mixed or dual heritage"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = true
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Some other race, ethnicity or origin"), isSelected:$tabbar8)
                            .onTapGesture {
                                selectedText = "Some other race, ethnicity or origin"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = true
                                tabbar9 = false
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Prefer not to say"), isSelected:$tabbar9)
                            .onTapGesture {
                                selectedText = "Prefer not to say"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = true
                                tabbar10 = false
                            }
                    
                    OptionSelected.init(txt: Binding.constant("Other"), isSelected: $tabbar10)
                            .onTapGesture {
                                selectedText = "Other"
                                tabbar1 = false
                                tabbar2 = false
                                tabbar3 = false
                                tabbar4 = false
                                tabbar5 = false
                                tabbar6 = false
                                tabbar7 = false
                                tabbar8 = false
                                tabbar9 = false
                                tabbar10 = true
                            }
                    }
                    ZStack{
                        
                        Capsule()
                            .fill(ThemeColor.pink)
                            //.foregroundColor(ThemeColor.pink)
                            .padding(.vertical,10)
                            .padding(.trailing,10)
                        
                        Text("Continue")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .foregroundColor(.white)
                        
                    }
                    .onTapGesture {
                        
                        if  (tabbar1 == false &&
                                tabbar2 == false &&
                                tabbar3 == false &&
                                tabbar4 == false &&
                                tabbar5 == false &&
                                tabbar6 == false &&
                                tabbar7 == false &&
                                tabbar8 == false &&
                                tabbar9 == false &&
                                tabbar10 == false)
                        {
                            alertTxt = "Please select atleast one option"
                           showAlert = true
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.ethnicity = selectedText
                        
                        
                        dataToTraverse.currentMentoringForm.full_name = callValsFOrUserName()
                        
                     
                        
                        dataToTraverse.currentMentoringForm.email = callValsFOrUserEmail()
                        
                        gtoNext=true
                        
                      //  dataToTraverse.modelQuiz = viewModel.currentValue.data?.quiz ?? [QuizElement.init(id: 0, title: "", mainTitle: "", passingMarks: "", perMcqsMarks: "", totalMarks: "", question: "", videoID: 0, videoDetailID: 0, courseID: 0, adminID: 0, createdAt: "", updatedAt: "", quizMcqs: nil)]
                        
                      //  viewModel.navToques = true
                        
                    }
                    .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                    NavigationLink("",destination:MentoringFormABout2(goToNext:$goToNext),isActive: $gtoNext)
                        .isDetailLink(false)
                       
                }
                
                
                
                
             
          
        }
        }
        .onAppear(){
       
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
       // .navigationBarItems(leading: btnBack)
        
        .overlay {
            
        }
        .alert(isPresented: $showAlert)
        {
            Alert(title: Text(alertTxt))
        }
        
    }
}

struct MentoringFormAbout_Previews: PreviewProvider {
    static var previews: some View {
        MentoringFormAbout(goToNext: Binding.constant(true))
    }
}



