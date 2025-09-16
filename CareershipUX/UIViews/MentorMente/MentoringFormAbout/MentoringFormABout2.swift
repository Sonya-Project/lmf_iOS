//
//  MentoringFormABout2.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import SwiftUI

struct MentoringFormABout2: View {
    
    @State var selectedText = ""
    @State var selectedText2 = ""
   
    @State var tabbar1 = false
    @State var tabbar2 = false
    @State var tabbar3 = false
    @State var tabbar4 = false
    @State var tabbar5 = false
    @State var tabbar6 = false

    
    
    @State var tabbar01 = false
    @State var tabbar02 = false
    @State var tabbar03 = false
    @State var tabbar04 = false
    @State var tabbar05 = false
    @State var tabbar06 = false
    @State var tabbar07 = false
    
    
   @State var otherForIdentity = ""
    
    @State var countrySelection = ""
    @State var linkdin = ""
   
    @Binding var goToNext : Bool
   
    @State var gtNext = false
    
    @State var showAlert = false
    @State var alertTxt = ""
    
    var body: some View {
        
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Mentoring Programme"))
      
            ScrollView{
                
                Group{
                Text("How do you identify? *")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                
                  
                    
                    OptionSelected.init(txt: Binding.constant("Female"), isSelected:$tabbar2)
                        .onTapGesture {
                            selectedText = "Female"
                            tabbar1 = false
                            tabbar2 = true
                            tabbar3 = false
                            tabbar4 = false
                            tabbar5 = false
                            tabbar6 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Male"), isSelected:$tabbar3)
                        .onTapGesture {
                            selectedText = "Male"
                            tabbar1 = false
                            tabbar2 = false
                            tabbar3 = true
                            tabbar4 = false
                            tabbar5 = false
                            tabbar6 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Non Binary"), isSelected:$tabbar4)
                        .onTapGesture {
                            selectedText = "Non Binary"
                            tabbar1 = false
                            tabbar2 = false
                            tabbar3 = false
                            tabbar4 = true
                            tabbar5 = false
                            tabbar6 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Gender Fluid"), isSelected:$tabbar5)
                        .onTapGesture {
                            selectedText = "Gender Fluid"
                            tabbar1 = false
                            tabbar2 = false
                            tabbar3 = false
                            tabbar4 = false
                            tabbar5 = true
                            tabbar6 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Other"), isSelected:$tabbar6)
                        .onTapGesture {
                           
                            tabbar1 = false
                            tabbar2 = false
                            tabbar3 = false
                            tabbar4 = false
                            tabbar5 = false
                            tabbar6 = true
                            selectedText=""
                        }
                
                if tabbar6 == true
                {
                CustomTextField.init(titleText: "Other (Type it here)", descriptionText: $selectedText)
                      
                }
                else
                {
                        CustomTextField.init(titleText: "Other (Type it here)", descriptionText: $selectedText)
                                .hidden()
                }
                }
               
            
                
                Group{
                Text("What do you currently do? *")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                
                    OptionSelected.init(txt: Binding.constant("Work"), isSelected:$tabbar01)
                        .onTapGesture {
                            selectedText2 = "Work"
                            tabbar01 = true
                            tabbar02 = false
                            tabbar03 = false
                            tabbar04 = false
                            tabbar05 = false
                            tabbar06 = false
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Study"), isSelected:$tabbar02)
                        .onTapGesture {
                            selectedText2 = "Study"
                            tabbar01 = false
                            tabbar02 = true
                            tabbar03 = false
                            tabbar04 = false
                            tabbar05 = false
                            tabbar06 = false
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Looking for a job"), isSelected:$tabbar03)
                        .onTapGesture {
                            selectedText2 = "Looking for a job"
                            tabbar01 = false
                            tabbar02 = false
                            tabbar03 = true
                            tabbar04 = false
                            tabbar05 = false
                            tabbar06 = false
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("In between jobs"), isSelected:$tabbar04)
                        .onTapGesture {
                            selectedText2 = "In between jobs"
                            tabbar01 = false
                            tabbar02 = false
                            tabbar03 = false
                            tabbar04 = true
                            tabbar05 = false
                            tabbar06 = false
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Run my own business"), isSelected:$tabbar05)
                        .onTapGesture {
                            selectedText2 = "Run my own business"
                            tabbar01 = false
                            tabbar02 = false
                            tabbar03 = false
                            tabbar04 = false
                            tabbar05 = true
                            tabbar06 = false
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Unemployed"), isSelected:$tabbar06)
                        .onTapGesture {
                            selectedText2 = "Unemployed"
                            tabbar01 = false
                            tabbar02 = false
                            tabbar03 = false
                            tabbar04 = false
                            tabbar05 = false
                            tabbar06 = true
                            tabbar07 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Other"), isSelected:$tabbar07)
                        .onTapGesture {
                        selectedText2 = "Other"
                            tabbar01 = false
                            tabbar02 = false
                            tabbar03 = false
                            tabbar04 = false
                            tabbar05 = false
                            tabbar06 = false
                            tabbar07 = true
                        }
                
                
                CustomTextField.init(titleText: "Select Country", descriptionText: $countrySelection)
                    
                    CustomTextField.init(titleText: "Please share your Linkedin URL", descriptionText: $linkdin)
                
             
                    
                    
                }
                //NExt button
                HStack{
                    
                
                    ZStack{
                     
                        Capsule()
                            .fill(Color("color_google"))
                           // .foregroundColor(ThemeColor.pink)
                            .padding(.vertical,10)
                            .padding(.trailing,10)
                        Text("Previous")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .foregroundColor(.black)
                    }
                    .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .leading)
                    .onTapGesture {
                        
                    }
                    
                   // .background(ThemeColor.pink)
                   
                    ZStack{
                        
                        Capsule()
                            .fill(ThemeColor.pink)
                           // .foregroundColor(ThemeColor.pink)
                            .padding(.vertical,10)
                            .padding(.trailing,10)
                        Text("Next")
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                            .foregroundColor(.white)
                        
                    }
                    .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .trailing)
                    .onTapGesture {
                        
                        if  (tabbar01 == false &&
                                tabbar02 == false &&
                                tabbar03 == false &&
                                tabbar04 == false &&
                                tabbar05 == false &&
                                tabbar06 == false &&
                                tabbar07 == false
                               )
                        {
                            alertTxt = "Please select atleast one option for work status"
                           showAlert = true
                            return
                        }
                        dataToTraverse.currentMentoringForm.currently_do = selectedText2
                        if  (tabbar1 == false &&
                                tabbar2 == false &&
                                tabbar3 == false &&
                                tabbar4 == false &&
                                tabbar5 == false &&
                                tabbar6 == false)
                        {
                            alertTxt = "Please select atleast one option for identity"
                           showAlert = true
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.identify = selectedText
                        
                        if countrySelection.count<1
                        {
                            alertTxt = "Please enter a country name"
                           showAlert = true
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.country = countrySelection
                        
                        if linkdin.count<1
                        {
                            alertTxt = "Please enter an Linkdin Profile link"
                           showAlert = true
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.linked_url = linkdin
                        
                       
                        
                       gtNext = true
                      
                        
                        
                    }
                   
                   // .background(ThemeColor.pink)
                }
                
                //.background(.black)
                .frame(width: UIScreen.main.bounds.width-20, height: 80, alignment: .bottom)
                .padding(.bottom,1)
                
                NavigationLink("",destination:SignupMentor(goToNext:$goToNext),isActive: $gtNext)
                    .isDetailLink(false)
                
                
             
          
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

struct MentoringFormABout2_Previews: PreviewProvider {
    static var previews: some View {
        MentoringFormABout2( goToNext: Binding.constant(true))
    }
}
