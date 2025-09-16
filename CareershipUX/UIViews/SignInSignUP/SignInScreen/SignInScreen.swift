//
//  SignInScreen.swift
//  CareershipUX
//
//  Created by Apple on 02/08/2022.
//

import SwiftUI

struct SignInScreen: View {
    
    @StateObject private var viewModel = HomeViewModel()
    
    init(){
        UIScrollView.appearance().bounces = false
    }
    
    
    @State private var userEmail = ""
    
    @State private var userPassword = ""
    
    @State private var showPassword = false
    
    @AppStorage("onboarding") var isOnboardingViewActive:Bool = true
    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
 
    @State private var isSignUpActive = false
    @State var currentLogin = true
 
    var body: some View {
        
        ScrollView{
            
            
            VStack{
                Group{
                    
                    ZStack{
                        
                        Image("upper_lines")
                            .scaledToFill()
                            .ignoresSafeArea()
                        
                    }
                    
                    Text("Welcome Back!")
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                    
                    
                    Text("Log in to see more")
                        .foregroundColor(.black)
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                    
                    
                    
                    
                    CustomTextField(titleText: "Enter your email", descriptionText:$userEmail)
                        .onTapGesture {
                            viewModel.alertTxt = ""
                        }
                    
                    CustomPasswordField(titleText: "Enter your password", descriptionText: $userPassword, isSecureField: $showPassword)
                        .onTapGesture {
                            viewModel.alertTxt = ""
                        }
                    
                    
                    Text("Forgot Password?")
                        .foregroundColor(ThemeColor.pink)
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .trailing)
                        .onTapGesture {
                            viewModel.isActiveForForgot.toggle()
                        }
                    // NavigationLink("",destination:ForgotPasswordRequestScreen(currentLoginC: $viewModel.isActiveForForgot),isActive: $viewModel.isActiveForForgot)
//                    NavigationLink("",destination:ForgotPasswordRequestScreen(currentLoginC: $viewModel.isActiveForForgot),isActive: $viewModel.isActiveForForgot)
//                        .isDetailLink(false)
                    
                    CustomButtonPink(buttonText: "Login")
                        .padding(.top,UIUXMargin.regular)
                        .onTapGesture {
                            
                            
                            UIApplication.shared.endEditing()
                            
                            if (!userEmail.isEmpty && !userPassword.isEmpty)
                            {
                                viewModel.showProgress = true
                                viewModel.postHomeData(par: ["email":userEmail,"password":userPassword])
                                
                                
                            }
                            else
                            {
                                viewModel.alertTxt = "Please enter email or password first"
                                
                                viewModel.showAlert = true
                                
                            }
                            
                            
                            
                            
                        }
                    NavigationLink("",destination:BottomBar(),isActive: $viewModel.isActiveForlogin)
                    
                        .alert(isPresented: $viewModel.showAlert) {
                            Alert(title: Text(viewModel.alertTxt))
                        }
                    
                    
                }
                
                //                    ZStack{
                //
                //                        Divider()
                //                            .foregroundColor(.gray)
                //
                //                        Text("Or Login with")
                //                            .padding(.horizontal)
                //                            .foregroundColor(Color("color_text_secondary"))
                //                            .background(ThemeColor.background)
                //                            .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                //
                //                    }
                //                    .padding(UIUXMargin.regular)
                //
                //                    CustomGoogleButton(buttonText: "Continue with Google")
                
                
                Spacer()
                
                HStack{
                    Text("Don’t have an account?")
                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                    Text(" Register Now")
                        .foregroundColor(ThemeColor.pink)
                        .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                }
                .padding(.bottom,55)
                .onTapGesture {
                    isSignUpActive = true
                }
                NavigationLink("",destination:SignUpScreen(),isActive: $isSignUpActive)
                
            }
            .background(Color.accentColor)
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .onTapGesture {
                UIApplication.shared.endEditing()
            }
        }
        .ignoresSafeArea()
        .onAppear(){
            isOnboardingViewActive = false
        }
        .overlay {
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
        }
        
    }
    
}




struct SignInScreen_Previews: PreviewProvider {
    static var previews: some View {
        SignInScreen()
    }
}



