//
//  ForgotPasswordRequestScreen.swift
//  CareershipUX
//
//  Created by Apple on 03/08/2022.
//

import SwiftUI

struct ForgotPasswordRequestScreen: View {
    
    @State private var userEmail = ""
    @StateObject private var viewModel = ForgotScreenViewModel()
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Binding var isBackToRoot: Bool
    
    var btnBack = CustomBackButton()
    
    var body: some View {
        
        ZStack {
            NavigationLink("", destination: OTPVerificationView(isBackToRoot: $isBackToRoot,email:userEmail), isActive: $viewModel.navTopasswordCreate)
            
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                
                Button {
                    presentationMode.wrappedValue.dismiss()
                } label: {
                    Image("BackArrow")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 21)
                }
                    
                
                Text("Forgot Password?")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                    .padding(.top,30)
                Text("Don't worry! It occurs. Please enter the email address linked with your account.")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .padding(.top,-10)
                
                CustomTextFieldView(placeholder: "Enter your email", text: $userEmail,keyboardType: .emailAddress)
                    .padding(.top,17)
                
                Button {
                    UIApplication.shared.endEditing()
                    if (userEmail.isEmpty) {
                        viewModel.alertTxt = "Please enter email first"
                        viewModel.showAlert = true
                    } else if !(userEmail.isValidEmail()) {
                        viewModel.alertTxt = "Please enter a valid email"
                        viewModel.showAlert = true
                    } else {
                        UIApplication.shared.endEditing()
                        viewModel.forgotPasswordUser(par: ["email":userEmail])
                    }
                } label: {
                    Text("Send Code")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,30)
                
                Spacer()
                
                HStack {
                    Spacer()
                    HStack(spacing: 5.0) {
                        Text("Remember password?")
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .foregroundColor(Color.black)
                        
                        //MARK: REGISTER ACCOUNT BUTTON
                        Button{
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Login")
                                .font(.custom(CustomFontInter.Bold, size: 15))
                                .foregroundColor(ThemeColor.pink)
                        }
                    }
                    Spacer()
                }
            }
            .padding(.horizontal,24)
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .ignoresSafeArea(.keyboard)
        .overlay {
            if (viewModel.showProgress) {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.showAlert) {
        } message: {
            Text(viewModel.alertTxt)
        }
        
    }
    
}

struct ForgotPasswordRequestScreen_Previews: PreviewProvider {
    static var previews: some View {
        ForgotPasswordRequestScreen(isBackToRoot: .constant(false))
    }
}


/*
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
//
                       if (userEmail.isEmpty)
                       {
                           viewModelForgot.alertTxt = "Please enter email first"
                           viewModelForgot.showAlert = true
                           return
                       }

                       if !(userEmail.isValidEmail())
                       {
                           viewModelForgot.alertTxt = "Please enter a valid email"
                           viewModelForgot.showAlert = true
                           return
                       }
//
//
                
                viewModelForgot.forgotPasswordUser(par: ["email":userEmail])
               
                
              //  viewModelForgot.navTopasswordCreate = true
                
             }
            
        NavigationLink("",destination:CreatePasswordScreen(currentLOgin:$currentLoginC, emailT:userEmail),isActive: $viewModelForgot.navTopasswordCreate)
            .isDetailLink(false)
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

 .overlay {
     if (viewModelForgot.showProgress)
     {
         ShadowedProgressViews()
        
     }
 }

 .alert(isPresented: $viewModelForgot.showAlert)
 {
     Alert(title:Text(viewModelForgot.alertTxt))
 }
 .onTapGesture {
     UIApplication.shared.endEditing()
 }
     // .ignoresSafeArea()
 .background(ThemeColor.background)
 .navigationBarBackButtonHidden(true)
 .navigationBarItems(leading: btnBack)
}

 */
