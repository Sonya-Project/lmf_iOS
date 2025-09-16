//
//  SIgnupMentor.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import Foundation
import SwiftUI


struct SignupMentor: View {
    
    @State var selectedText = ""
    @State var selectedText2 = ""
   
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
    @State var tabbar11 = false
    @State var tabbar12 = false
    @State var tabbar13 = false
    @State var tabbar14 = false
    @State var tabbar15 = false
    @State var tabbar16 = false
    @State var tabbar17 = false
    @State var tabbar18 = false
    @State var tabbar19 = false
  
    
    
    @State var tabbar01 = false
    @State var tabbar02 = false
    @State var tabbar03 = false
    @State var tabbar04 = false
    @State var tabbar05 = false
    @State var tabbar06 = false
    @State var tabbar07 = false
    @State var tabbar08 = false
    @State var tabbar09 = false
    @State var tabbar010 = false
    
   
    @State var gToNext = false
    @Binding var goToNext:Bool
    
    @State var showAlert = false
    @State var alertTxt = ""
    
    var body: some View {
        
    VStack{
           
    NavTitleWithoutBack.init(currentTitle: Binding.constant("Mentoring Programme"))
      
    ScrollView{
                
           Group{
//               if dataToTraverse.currentMentoringForm.role=="mentor"
//               {
//                Text("Signing up as a MENTOR")
//                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
//                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
//               }
//               else
//               {
//                   Text("Signing up as a MENTEE")
//                       .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
//                       .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
//               }
               Group{
               Text(" What industry do you have (the most) experience in? *")
                   .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                   .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
               
              
                    OptionSelected.init(txt: Binding.constant("Marketing"), isSelected:$tabbar1)
                        .onTapGesture {
                            selectedText = "Marketing"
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
                            tabbar11 = false
                           tabbar12 = false
                           tabbar13 = false
                          tabbar14 = false
                          tabbar15 = false
                           tabbar16 = false
                           tabbar17 = false
                           tabbar18 = false
                         tabbar19 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Technology"), isSelected:$tabbar2)
                        .onTapGesture {
                            selectedText = "Technology"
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
                            tabbar11 = false
                           tabbar12 = false
                           tabbar13 = false
                          tabbar14 = false
                          tabbar15 = false
                           tabbar16 = false
                           tabbar17 = false
                           tabbar18 = false
                         tabbar19 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Digital"), isSelected:$tabbar3)
                        .onTapGesture {
                            selectedText = "Digital"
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
                            tabbar11 = false
                           tabbar12 = false
                           tabbar13 = false
                          tabbar14 = false
                          tabbar15 = false
                           tabbar16 = false
                           tabbar17 = false
                           tabbar18 = false
                         tabbar19 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Entrepreneurship/Business"), isSelected:$tabbar4)
                        .onTapGesture {
                            selectedText = "Entrepreneurship/Business"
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
                            tabbar11 = false
                           tabbar12 = false
                           tabbar13 = false
                          tabbar14 = false
                          tabbar15 = false
                           tabbar16 = false
                           tabbar17 = false
                           tabbar18 = false
                         tabbar19 = false
                        }
                    
                    OptionSelected.init(txt: Binding.constant("Creative"), isSelected:$tabbar5)
                        .onTapGesture {
                            selectedText = "Creative"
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
                            tabbar11 = false
                           tabbar12 = false
                           tabbar13 = false
                          tabbar14 = false
                          tabbar15 = false
                           tabbar16 = false
                           tabbar17 = false
                           tabbar18 = false
                         tabbar19 = false
                        }
                    
               OptionSelected.init(txt: Binding.constant("Media/Arts"), isSelected:$tabbar6)
                   .onTapGesture {
                       selectedText = "Media/Arts"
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
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Politics"), isSelected:$tabbar7)
                   .onTapGesture {
                       selectedText = "Politics"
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
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Banking/Finance"), isSelected:$tabbar8)
                   .onTapGesture {
                       selectedText = "Banking/Finance"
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
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Law"), isSelected:$tabbar9)
                   .onTapGesture {
                       selectedText = "Law"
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
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               }
               Group{
               OptionSelected.init(txt: Binding.constant("Education"), isSelected:$tabbar10)
                   .onTapGesture {
                       selectedText = "Education"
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
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
                   
               
               
           
               OptionSelected.init(txt: Binding.constant("Social charity/Enterprise"), isSelected:$tabbar11)
                   .onTapGesture {
                       selectedText = "Social charity/Enterprise"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = true
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Academia"), isSelected:$tabbar12)
                   .onTapGesture {
                       selectedText = "Academia"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = true
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Wellness/Health"), isSelected:$tabbar13)
                   .onTapGesture {
                       selectedText = "Wellness/Health"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = true
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Coaching"), isSelected:$tabbar14)
                   .onTapGesture {
                       selectedText = "Coaching"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = true
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Consultancy"), isSelected:$tabbar15)
                   .onTapGesture {
                       selectedText = "Consultancy"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = true
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Fashion/Lifestyle/Beauty"), isSelected:$tabbar16)
                   .onTapGesture {
                       selectedText = "Fashion/Lifestyle/Beauty"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = true
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Data"), isSelected:$tabbar17)
                   .onTapGesture {
                       selectedText = "Data"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = true
                      tabbar18 = false
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Accounting"), isSelected:$tabbar18)
                   .onTapGesture {
                       selectedText = "Accounting"
                       tabbar1 = false
                      tabbar2 = false
                   tabbar3 = false
                      tabbar4 = false
                      tabbar5 = false
                      tabbar6 = false
                     tabbar7 = false
                     tabbar8 = false
                     tabbar9 = false
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = true
                    tabbar19 = false
                   }
               OptionSelected.init(txt: Binding.constant("Other"), isSelected:$tabbar19)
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
                     tabbar10 = false
                       tabbar11 = false
                      tabbar12 = false
                      tabbar13 = false
                     tabbar14 = false
                     tabbar15 = false
                      tabbar16 = false
                      tabbar17 = false
                      tabbar18 = false
                    tabbar19 = true
                    selectedText = ""
                      
                   }
               }
                
               if tabbar19{
                CustomTextField.init(titleText: "Other (Type it here)", descriptionText: $selectedText)
               }
               else
               {
                   CustomTextField.init(titleText: "Other (Type it here)", descriptionText: $selectedText)
                      .hidden()
               }
             
                }
               
            
                
                Group{
                    
                    if dataToTraverse.currentMentoringForm.role=="mentor"
                    {
                        Text("What is the one thing you are able to support us with? *")
                            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                            .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                    }
                    else
                    {
                        Text("What is the one thing you would like to have support with? *")
                            .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                            .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                    }
                    
                  
               
                
                    OptionSelected.init(txt: Binding.constant("Public Speaking"), isSelected:$tabbar01)
                        .onTapGesture {
                           selectedText2 = "Public Speaking"
                           tabbar01 = true
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                  
                    OptionSelected.init(txt: Binding.constant("Overall Confidence"), isSelected:$tabbar02)
                        .onTapGesture {
                           selectedText2 = "Overall Confidence"
                           tabbar01 = false
                           tabbar02 = true
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Entering the Workplace"), isSelected:$tabbar03)
                        .onTapGesture {
                           selectedText2 = "Entering the Workplace"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = true
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    
                    Group{
                    OptionSelected.init(txt: Binding.constant("Interview Skills and CV Best Practice"), isSelected:$tabbar04)
                        .onTapGesture {
                           selectedText2 = "Interview Skills and CV Best Practice"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = true
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Navigating the Workplace"), isSelected:$tabbar05)
                        .onTapGesture {
                           selectedText2 = "Navigating the Workplace"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = true
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Applying for your Next Role"), isSelected:$tabbar06)
                        .onTapGesture {
                           selectedText2 = "Applying for your Next Role"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = true
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Changing Industry"), isSelected:$tabbar07)
                        .onTapGesture {
                           selectedText2 = "Changing Industry"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = true
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Industry Knowledge"), isSelected:$tabbar08)
                        .onTapGesture {
                           selectedText2 = "Industry Knowledge"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = true
                           tabbar09 = false
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Starting a Business"), isSelected:$tabbar09)
                        .onTapGesture {
                           selectedText2 = "Starting a Business"
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = true
                           tabbar010 = false
                            
                        }
                    OptionSelected.init(txt: Binding.constant("Other"), isSelected:$tabbar010)
                        .onTapGesture {
                           selectedText2 = ""
                           tabbar01 = false
                           tabbar02 = false
                           tabbar03 = false
                           tabbar04 = false
                           tabbar05 = false
                           tabbar06 = false
                           tabbar07 = false
                           tabbar08 = false
                           tabbar09 = false
                           tabbar010 = true
                            
                        }
                   
                    
                    
                        if tabbar010{
                            CustomTextField.init(titleText: "Other", descriptionText: $selectedText2)
                        }else
                        {
                            CustomTextField.init(titleText: "Other", descriptionText: $selectedText2)
                                .hidden()
                        }
               
                
                }
                    
                    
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
                       
                        if selectedText.count<1
                        {
                            showAlert = true
                            alertTxt = "Please select one option"
                            return
                        }
                        
                        if selectedText2.count<1
                        {
                            showAlert = true
                            alertTxt = "Please select one option"
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.experience = selectedText
                        
                        dataToTraverse.currentMentoringForm.support = selectedText2
                        gToNext = true
                        
                    }
                   
                   // .background(ThemeColor.pink)
                }
                
                //.background(.black)
                .frame(width: UIScreen.main.bounds.width-20, height: 80, alignment: .bottom)
                .padding(.bottom,1)
                
        NavigationLink("",destination:SignUpMentor2(goToNext:$goToNext),isActive: $gToNext)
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
        
    }
}

struct SignupMentor_Previews: PreviewProvider {
    static var previews: some View {
        SignupMentor( goToNext: Binding.constant(true))
    }
}
