//
//  SignUpMentor2.swift
//  CareershipUX
//
//  Created by Apple on 07/09/2022.
//

import SwiftUI

struct SignUpMentor2: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @State var selectedText = ""
   
    @State var currentworkplace = ""
    
    @State var howuKnow = ""
    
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
   
    @Binding var goToNext : Bool
    
    @StateObject var viewModel = formViewModel()
    
    
    @State var showAlert = false
    @State var alertTxt = ""
    
    var body: some View {
        
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Mentoring Programme"))
      
            ScrollView{
                
                
                Text("Where do you currently work/study (please mention role + company/school)? *")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                
                CustomTextField.init(titleText: "Type here (Write N/A it not applicable)", descriptionText: $currentworkplace)
                
                
                Text("How did you find out about this programme?")
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                
                
                CustomTextField.init(titleText: "Type here (Help our marketing and comms)", descriptionText:$howuKnow)
                
               Spacer()
            
                VStack{
              
                    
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
                        
                      
                        
                      
                        if currentworkplace.count<1
                        {
                            alertTxt = "Please enter a place "
                           showAlert = true
                            return
                        }
                        
                        dataToTraverse.currentMentoringForm.currently_work = currentworkplace
                        
                        if howuKnow.count<1
                        {
                            alertTxt = "Please enter any suggestion"
                           showAlert = true
                            return
                        }
                       
                       //  NavigationUtil.popToRootView()
                        
                       // self.presentationMode.wrappedValue.dismiss()
                        
                       // goToNext=false
                       
                       dataToTraverse.currentMentoringForm.programme = howuKnow
                        
                        if dataToTraverse.currentMentoringForm.role=="mentee"
                        {
                        viewModel.postMenteeFOrm(par: dataToTraverse.currentMentoringForm)
                                
                        }
                        else
                        {
                            viewModel.postMentorFOrm(par: dataToTraverse.currentMentoringForm)
                        }
                        
                       
                      
                        
                      //  dataToTraverse.modelQuiz = viewModel.currentValue.data?.quiz ?? [QuizElement.init(id: 0, title: "", mainTitle: "", passingMarks: "", perMcqsMarks: "", totalMarks: "", question: "", videoID: 0, videoDetailID: 0, courseID: 0, adminID: 0, createdAt: "", updatedAt: "", quizMcqs: nil)]
                        
                      //  viewModel.navToques = true
                        
                    }
                    .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                  //  .onReceive(viewModel.didSendRequest) { _ in
                               // presentationMode.wrappedValue.dismiss()
                        
                       
                      //
                     //       }
                   // NavigationLink("",destination:MentoringFormABout2( goToNext: $goToNext),isActive: $goToNext)
                     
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
            
            if viewModel.hasData{
                
                   
                    VStack{
                        
                        Spacer()
                        
                        VStack{
                            
                            Text("")
                                .foregroundColor(.black)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .padding(.top,5)
                            
                            Text("Request has been generated Continue to Home!")
                                .foregroundColor(.black)
                                .lineLimit(8)
                                .minimumScaleFactor(0.5)
                                .multilineTextAlignment(.center)
                                .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                                .frame(width: UIScreen.main.bounds.width-80)
                                .padding(.top,5)
                            Spacer()
                            HStack{
                                
                         
                                
                                
                                ZStack{
                                    
                                    Capsule()
                                        .fill(ThemeColor.pink)
                                       // .foregroundColor(ThemeColor.pink)
                                        .padding(.vertical,10)
                                        .padding(.trailing,10)
                                    Text("Continue")
                                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                        .foregroundColor(.white)
                                    
                                }
                                .frame(width: UIScreen.main.bounds.width*0.55, height: 60, alignment: .trailing)
                                .onTapGesture {
                                   goToNext = false
                                }
                               
                               // .background(ThemeColor.pink)
                            }
                            
                            //.background(.black)
                          
                          
                            
                            
                          
                        }
                        .frame(width: UIScreen.main.bounds.width-50, height: UIScreen.main.bounds.width-200, alignment: .center)
                        .background(.white)
                        .cornerRadius(18)
                        .shadow(radius: 5)
                        Spacer()
                        
                    }
                .frame(width: UIScreen.main.bounds.width, height:  UIScreen.main.bounds.height, alignment: .center)
                .background(Color("BackgroundMain-blurr"))
                
                    
                
            }
            
            
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
        }
        .alert(isPresented: $viewModel.showAlert)
        {
            Alert(title: Text(viewModel.alertTxt))
        }
        
    }
}

struct SignUpMentor2_Previews: PreviewProvider {
    static var previews: some View {
        SignUpMentor2(goToNext: Binding.constant(false))
    }
}
