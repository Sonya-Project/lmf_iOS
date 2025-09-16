//
//  CreateNewPasswordVeiw.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/09/2023.
//

import SwiftUI

struct CreateNewPasswordView: View {
    
    @StateObject var viewModel = CreateNewPasswordViewModel()
    @Binding var isBackToRoot: Bool
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @State var newPasswordTxt: String = ""
    @State var confirmPasswordTxt: String = ""
    @State var otp: String = ""
    @State var email: String = ""
    
    var body: some View {
        ZStack {
            NavigationLink("", destination: PasswordChangedSuccessView(isBackToRoot: $isBackToRoot), isActive: $viewModel.navTopasswordCreate)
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
                
                Text("Create new Password")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                    .padding(.top,30)
                Text("Your new password must be unique from those previously used.")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .padding(.top,-10)
                
                VStack(spacing: 20) {
                    
                    SecureTextField(placeholder: "New password", text: $newPasswordTxt)
                    SecureTextField(placeholder: "Confirm password", text: $confirmPasswordTxt)
                    
                }
                .padding(.top,17)
                
                Button {
                    if (newPasswordTxt.isEmpty)
                    {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter a password"
                        return
                    }
                    
                    if !(newPasswordTxt==confirmPasswordTxt)
                    {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Password and confirm password does not match"
                        return
                    }
                    viewModel.updatePasswordUser(par: sendParamUpdatePassword.init(email: email, resetCode: otp, message: "", new_password: newPasswordTxt))
                } label: {
                    Text("Reset Password")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,30)
                
                Spacer()
                
            }
            .padding(.horizontal, 24)
            
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
            .ignoresSafeArea(.keyboard)
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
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

struct CreateNewPasswordView_Previews: PreviewProvider {
    static var previews: some View {
        CreateNewPasswordView(isBackToRoot: .constant(false))
    }
}


