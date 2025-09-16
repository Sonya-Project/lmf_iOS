//
//  LoginView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI

struct LoginView: View {
    
    @State var emailText: String = ""
    @State var passwordText: String = ""
    @State var backToRootFromForgetPassword: Bool = false
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            
            VStack(alignment: .leading) {
                
                Image("logo_lmf")
                    .resizable()
                    .frame(width: 74,height: 74)
                
                
                    .padding(.top,26)
                
                Text("Welcome Back!")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                Text("Log in to see more")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                
                
                VStack(spacing: 15) {
                    VStack(spacing: 20) {
                        CustomTextFieldView(placeholder: "Enter your email", text: $emailText,keyboardType: .emailAddress)
                        
                        SecureTextField(placeholder: "Enter your passsword", text: $passwordText)
                        
                    }
                    HStack {
                        Spacer()
                        NavigationLink(destination: ForgotPasswordRequestScreen(isBackToRoot: $backToRootFromForgetPassword), isActive: $backToRootFromForgetPassword) {
                            Text("Forgot password?")
                                .font(.custom(CustomFontInter.SemiBold, size: 15))
                                .foregroundColor(ThemeColor.pink)
                        }
                    }
                }
                .padding(.top,50)
                
                
                //MARK: LOGIN BUTTON
                Button{
                    if emailText.isEmpty || passwordText.isEmpty {
                        viewModel.showAlert = true
                        viewModel.errorText = "Please enter email or password first"
                    } else {
                        UIApplication.shared.endEditing()
                        viewModel.loginUser(parameter: ["email": emailText,"password":passwordText])
                    }
                } label: {
                    Text("Login")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,30)
                
                Spacer()
                
                HStack {
                    Spacer()
                    HStack(spacing: 5.0) {
                        Text("Don't have an account?")
                            .font(.custom(CustomFontInter.Medium, size: 15))
                            .foregroundColor(Color.black)
                        
                        //MARK: REGISTER ACCOUNT BUTTON
                        NavigationLink{
                            SignUpScreen()
                        } label: {
                            Text("Register Now")
                                .font(.custom(CustomFontInter.Bold, size: 15))
                                .foregroundColor(ThemeColor.pink)
                        }
                    }
                    Spacer()
                }
            }
            .padding(.horizontal,24)
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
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
            Text(viewModel.errorText)
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
    }
}
