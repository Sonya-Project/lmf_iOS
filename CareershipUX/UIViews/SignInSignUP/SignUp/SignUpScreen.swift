//
//  SignUpScreen.swift
//  CareershipUX
//
//  Created by Apple on 03/08/2022.

import SwiftUI

struct SignUpScreen: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @StateObject private var viewModel = SignUpViewModel()
    
    @State var nameTxt: String = ""
    @State var emailTxt: String = ""
    @State var phoneTxt: String = ""
    @State var passwordTxt: String = ""
    @State var confirmPasswordTxt: String = ""
    @State var termCondition: Bool = false
    
    var body: some View {
        ZStack {
            NavigationLink("", destination: OTPVerificationView(isBackToRoot: .constant(false),email: emailTxt,isComingFromSignup: true), isActive: $viewModel.isActiveForVerification)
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
                
                
                Text("Signup")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                    .padding(.top,30)
                Text("Create an account to get started ")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .padding(.top,-10)
                
                VStack(spacing: 20) {
                    
                    CustomTextFieldView(placeholder: "Enter Name", text: $nameTxt)
                    
                    CustomTextFieldView(placeholder: "Email Address", text: $emailTxt,keyboardType: .emailAddress)
                    
                    //CustomTextFieldView(placeholder: "Phone Number", text: $phoneTxt,keyboardType: .phonePad)
                }
                .padding(.top,50)
                
                Text("Password")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .padding(.top,20)
                
                VStack(spacing: 20) {
                    SecureTextField(placeholder: "Create a password", text: $passwordTxt)
                    SecureTextField(placeholder: "Confirm password", text: $confirmPasswordTxt)
                }
                
                
                HStack(alignment: .top,spacing: 16) {
                    Button {
                        termCondition.toggle()
                    } label: {
                        Image(termCondition ? "checkbox_checked" : "checkbox_unchecked")
                            .resizable()
                            .frame(width:20,height: 20)
                    }
                    .padding(.top,6)
                    Text("\(attributedString.0) [\(attributedString.1)](https://docs.google.com/document/d/1vywFqHV4L-36G6yUHm1sCulk1962bdD8R0rSUbVsYS4/edit?usp=drivesdk) \(attributedString.2) [\(attributedString.3)]( https://docs.google.com/document/d/1wi2q322r3QpKGz3rUk-wrZkIxloTIY_K/edit)")
                        .environment(\.openURL, OpenURLAction { url in
                            UIApplication.shared.open(url)
                            return .handled
                        })
                }
                
                Button {
                    guard termCondition else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please click the checkbox to agree the terms and continue"
                        return
                    }
                    
                    guard !nameTxt.isEmpty else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter a Name"
                        return
                    }
                    
                    guard !emailTxt.isEmpty else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter an email"
                        return
                    }
                    
                    guard emailTxt.isValidEmail() else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Email is not valid"
                        return
                    }
                    
                    guard !passwordTxt.isEmpty else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter a password"
                        return
                    }
                    
                    guard !confirmPasswordTxt.isEmpty else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter a password"
                        return
                    }
                    
                    guard passwordTxt == confirmPasswordTxt else {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Password and confirm password does not match"
                        return
                    }
                    viewModel.postSignUpData(par: ["email":emailTxt,"full_name":nameTxt,"password":passwordTxt])
                    
                } label: {
                    Text("Signup")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,20)
                
                Spacer()
            }
            .padding(.horizontal,24)
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
            .ignoresSafeArea(.keyboard)
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .overlay{
            if viewModel.showProgress {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.showAlert) {
        } message: {
            Text(viewModel.alertTxt)
        }
        
    }
    
    private var attributedString: (AttributedString, AttributedString, AttributedString, AttributedString) {
           var first = AttributedString("I've read and agree with the")
           var secon = AttributedString("Terms and Conditions")
           var third = AttributedString("and the")
           var fourt = AttributedString("Privacy Policy.")
           if let temp = first.range(of: "I've read and agree with the") {
               first[temp].font = .custom(CustomFontUrbanist.Medium, size: 13)
               first[temp].foregroundColor = ThemeColor.gray
           }
        
        if let termCondition = secon.range(of: "Terms and Conditions") {
                    secon[termCondition].font = .custom(CustomFontUrbanist.Medium, size: 13)
                    secon[termCondition].foregroundColor = ThemeColor.pink
                }
        
        if let temp = third.range(of: "and the") {
                   third[temp].font = .custom(CustomFontUrbanist.Medium, size: 13)
                   third[temp].foregroundColor = ThemeColor.gray
               }

        
        if let termCondition = fourt.range(of: "Privacy Policy.") {
                  fourt[termCondition].font = .custom(CustomFontUrbanist.Medium, size: 13)
                  fourt[termCondition].foregroundColor = ThemeColor.pink
              }
        
        return (first, secon, third, fourt)
    }
}
//struct SignUpScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        SignUpScreen()
//    }
//}

//struct SignUpScreen: View {
//
//    init(){
//        UIScrollView.appearance().bounces = false
//    }
//
//    @State private var userName = ""
//
//    @State private var userEmail = ""
//
//    @State private var userPassword = ""
//
//    @State private var userConfirmPassword = ""
//
//    @State private var passwordShow = false
//
//    @State private var passwordConfirmShow = false
//
//    @State private var checbox_img = false
//
//
//    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
//
//    @StateObject private var viewModel = signViewModel()
//
//
//    var btnBack = CustomBackButton()
//
//
//    var body: some View {
//
//    VStack{
//            //MARK: Background and top nav back icon
//        ZStack {
//
//                Image("upper_lines")
//                .scaledToFill()
//                .ignoresSafeArea()
//                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
//
//
//                }//:End of top lines and back button
//
//        VStack{
//
//        }
//        .frame(width: UIScreen.main.bounds.width, height:45, alignment: .center)
//        .background(ThemeColor.background)
//        .foregroundColor(ThemeColor.background)
//        .zIndex(4)
//
//            //MARK: - Screen Content
//        ScrollView
//        {
//
//           Group{
//
//               //MARK: Title Texts
//            Text("Signup")
//                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
//                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
//
//
//            Text("Create an account to get started")
//                .foregroundColor(.black)
//                .lineLimit(2)
//                .multilineTextAlignment(.center)
//                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
//                .padding(.bottom)
//
//               //MARK: Name Textfield
//
//               CustomTextField(titleText: "Name", descriptionText: $userName)
//
//               //MARK: Email Textfield
//
//               CustomTextField(titleText: "Email Address", descriptionText: $userEmail)
//
//
//                }
//
//           Group{
//
//
//
//               Text("Password")
//                   .foregroundColor(.black)
//                   .lineLimit(2)
//                   .multilineTextAlignment(.center)
//                   .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//                   .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
//                   .padding(.top)
//               //MARK: Pasword Textfield
//
//               CustomPasswordField(titleText: "Create a Password", descriptionText: $userPassword, isSecureField: $passwordShow)
//
//               //MARK: Confirm password Textfield
//               CustomPasswordField(titleText: "Confirm Password", descriptionText: $userConfirmPassword, isSecureField: $passwordConfirmShow)
//
//               //MARK: Terms and condition
//               HStack{
//
//                   VStack{
//
//                       Image(checbox_img ? "checkbox_checked" : "checkbox_unchecked")
//                       .resizable()
//                       .scaledToFill()
//                       .frame(width: 20, height: 20, alignment: .leading)
//                       .padding(.trailing)
//
//                   }
//                   .onTapGesture {
//                       checbox_img.toggle()
//                   }
//
//                   VStack(alignment: .leading){
//
//
//                       HStack{
//
//
//                       Text("I agree with the")
//                               .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//
//
//                       Text("Terms and Conditions")
//                               .foregroundColor(ThemeColor.pink)
//                               .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
//
//
//                       }
//
//
//                       HStack{
//
//
//                        Text("and the")
//                               .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//
//
//                       Text("Privacy Policy.")
//                               .foregroundColor(ThemeColor.pink)
//                               .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
//
//                      }
//
//
//                   }
//               }
//               .frame( alignment: .leading)
//               .padding()
//               //End of Terms and condition section
//
//
//
//           }
//
//            //MARK: Login n GOogle login button
//
//           Group{
//               CustomButtonPink(buttonText: "Sign up")
//
//               .onTapGesture {
//
//
//                   if (checbox_img==false)
//                   {
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Please click the checkbox to agree the terms and continue"
//                       return
//                   }
//
//                   if (userName.isEmpty)
//                   {
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Please enter a Name"
//                       return
//                   }
//
//
//
//                   if (userEmail.isEmpty)
//                   {
//
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Please enter an email"
//                       return
//                   }
//
//                   if !(userEmail.isValidEmail())
//                   {
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Email is not valid"
//                       return
//                   }
//
//                   if (userPassword.isEmpty)
//                   {
//
//
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Please enter a Name"
//                       return
//                   }
//
//                   if !(userPassword==userConfirmPassword)
//                   {
//                       viewModel.showAlert = true
//                       viewModel.alertTxt = "Password and confirm password does not match"
//                       return
//                   }
//
//
//
//               viewModel.postSignUpData(par: ["email":userEmail,"full_name":userName,"password":userPassword])
//
//               }
//
//               NavigationLink("",destination:OTPVerificationScrren(),isActive: $viewModel.isActiveForVerification)
//                   .isDetailLink(false)
//                .alert(isPresented: $viewModel.showAlert) {
//                           Alert(title: Text(viewModel.alertTxt))
//                    }
//
////        ZStack{
////
////                Divider()
////                       .foregroundColor(.gray)
////
////                   Text("Or continue with")
////                       .padding(.horizontal)
////                       .foregroundColor(Color("color_text_secondary"))
////                       .background(ThemeColor.background)
////                       .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
////
////               }
////               .padding(UIUXMargin.regular)
////
////               CustomGoogleButton(buttonText: "Continue with Google")
////
//
//               Spacer()
//
//
//               HStack{
//
//               }
//               .frame( height: 50)
//
//
//
//               HStack{
//                   Text("Already have an account?")
//                       .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
//                   Text(" Login Now")
//                       .foregroundColor(ThemeColor.pink)
//                       .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
//               }
//               .padding(.bottom,50)
//               .onTapGesture {
//                   self.presentationMode.wrappedValue.dismiss()
//                }
//            }
//        }
//        .zIndex(-1)
//          //:End of content screen ScrollView
//
//        }
//        .onTapGesture {
//            UIApplication.shared.endEditing()
//        }
//       .ignoresSafeArea()
//        .background(ThemeColor.background)
//        .navigationBarBackButtonHidden(true)
//        //.navigationBarHidden(true)
//        .navigationBarItems(leading: btnBack)
//        .overlay {
//            if (viewModel.showProgress)
//            {
//                ShadowedProgressViews()
//            }
//
//
//        }
//
//    }
//
//}
//
//}
