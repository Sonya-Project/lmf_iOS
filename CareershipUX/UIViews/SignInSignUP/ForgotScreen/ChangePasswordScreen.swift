//
//  ChangePasswordScreen.swift
//  CareershipUX
//
//  Created by Apple on 14/08/2022.
//


import SwiftUI

struct CHangePasswordScreen: View {
    
    @State private var userEmail = ""
    @StateObject private var viewModelForgot = ForgotScreenViewModel()
    @State var isAlert = false
   @State var txtALert = ""
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @AppStorage("forgotEmail") var forgotEMail = ""
    
   
    var btnBack = CustomBackButton()
       
    
    var body: some View {
        
        VStack{
            //MARK: Background and top nav back icon
            ZStack{
               
                Image("upper_lines")
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                .ignoresSafeArea()
              
                }//:End of top lines and back button
           
            
            //MARK: - Screen Content
        
           Group{
              
                    //MARK: Title Texts
               
            Text("Forgot Password?")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
               
            Text("Don't worry! It occurs. Please enter the email address linked with your account.")
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                .padding(.bottom)
           
               //MARK: Email Textfield
               
               CustomTextField(titleText: "Enter your email", descriptionText: $userEmail)
                  
                }
         
            //MARK: Reset button
            
           Group{
               
               
               CustomButtonPink(buttonText: "Send Code")
                   .padding()
                   .onTapGesture {
                       
                       if (userEmail.isEmpty)
                       {
                           txtALert = "Please enter email first"
                         isAlert = true
                           return
                       }
                       
                       if !(userEmail.isValidEmail())
                       {
                           txtALert = "Please enter a valid email"
                          isAlert = true
                           return
                       }
                       
                       
                       
                     //  viewModelForgot.postResendCode(par: ["email":userEmail])
                      
                    }
                    .alert(isPresented: $isAlert)
                    {
                       Alert(title: Text(txtALert))
                    }
              
               Spacer()
              
          
               
               
               
               HStack{
                   Text("Remember Password?")
                       .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                   Text(" Login")
                       .foregroundColor(ThemeColor.pink)
                       .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
               }
               .padding(.bottom,10)
               .onTapGesture {
                   self.presentationMode.wrappedValue.dismiss()
                    }
                }
            
          //:End of content screen ScrollView
            
        }
        
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
            // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: btnBack)
    }
       
}

struct CHangePasswordScreen_Previews: PreviewProvider {
    static var previews: some View {
        CHangePasswordScreen()
    }
}
