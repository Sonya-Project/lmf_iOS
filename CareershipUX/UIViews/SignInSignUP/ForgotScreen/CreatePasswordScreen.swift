//
//  ForgotPasswordRequestScreen.swift
//  CareershipUX
//
//  Created by Apple on 03/08/2022.
//

import SwiftUI

struct CreatePasswordScreen: View {
    
    @State private var userPassword = ""
    @State private var userConfirmPassword = ""
    @Binding var currentLOgin:Bool
    @State var showPassword = false
    @State var showPasswordCinfirm = false
    @State var usrOTP = ""
    var emailT:String
    @StateObject var viewModel = ChangePaswrodViewModel()
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    
    var btnBack = CustomBackButton()
    
    var body: some View {
        
        VStack{
            //MARK: Background and top nav back icon
            ZStack{
               
                
                Image("upper_lines")
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                
                
               
            ZStack {
                    
                    Rectangle()
                        .cornerRadius(12)
                        .foregroundColor(Color.gray)
//                        .foregroundColor(Color("color_icon_back"))
                        .frame(width: 42, height: 42, alignment: .center)
                    
                    Image("icon_back")
                        .resizable()
                        .scaledToFit()
                        .padding(.vertical,12)
                        .frame(width: 40, height: 40, alignment: .center)
                    
                }
            .offset( y: 35)
            .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
                
               
                
                }//:End of top lines and back button
            .ignoresSafeArea()
            
            //MARK: - Screen Content
        
           Group{
              
                  
              
               //MARK: Title Texts
            Text("Create new Password")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
               
            Text("Your new password must be unique from those previously used.")
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                .padding(.bottom)
           
               //MARK: Email Textfield
               
               CustomTextField(titleText: "Enter OTP", descriptionText: $usrOTP)
               
               CustomPasswordField(titleText: "Enter your password", descriptionText: $userPassword, isSecureField: $showPassword)
                   .onTapGesture {
                     //  viewModel.alertTxt = ""
                   }
               
               CustomPasswordField(titleText: "Confirm your password", descriptionText: $userConfirmPassword, isSecureField: $showPasswordCinfirm)
                   .onTapGesture {
                       
                   }
                  
                }
            
            //MARK: Reset button
            
           Group{
               
               CustomButtonPink(buttonText: "Reset Password")
                   .padding()
               .onTapGesture {
                   
                   if usrOTP.isEmpty{
                       viewModel.showAlert = true
                       viewModel.alertTxt = "Please enter a valid OTP"
                       return
                   }
                   
                   if (userPassword.isEmpty)
                   {
                       viewModel.showAlert = true
                       viewModel.alertTxt = "Please enter a Name"
                       return
                   }
                   
                   if !(userPassword==userConfirmPassword)
                   {
                       viewModel.showAlert = true
                       viewModel.alertTxt = "Password and confirm password does not match"
                       return
                   }
                   
                 
                   
                   viewModel.updatePasswordUser(par: sendParamUpdatePassword.init(email: emailT, resetCode: usrOTP, message: "", new_password: userPassword))
                  
               }
               
               Spacer()
              
          
               
               
             
                }
        
       
          //:End of content screen ScrollView
           
            
            
          
        }
        .onAppear(){
           
        }
        
        .overlay {
            
            
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
               
            }
            
            
        
                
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
                                
                                Text("Password is changed successfully!")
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
                                       currentLOgin = false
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
            Alert(title:Text(viewModel.alertTxt))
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

struct CreatePasswordScreen_Previews: PreviewProvider {
    static var previews: some View {
        CreatePasswordScreen.init(currentLOgin: Binding.constant(false), emailT: "slkddslkf")
    }
}




import Foundation
import Combine

class ChangePaswrodViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var showProgress = false
    @Published var showAlert = false
    @Published var alertTxt = ""
    @Published var navTopasswordCreate = false
    @Published var currentValue = SignUpOTPData.init(status: nil, statusCode: 0, message: nil, data: nil, error: nil)
  @Published var hasData = false
    
    
   func updatePasswordUser(par:sendParamUpdatePassword) {
       var paramDoc = [  "email":par.email,
                         "resetCode" : par.resetCode,
                         "new_password" : par.new_password]
       showProgress = true
       NetworkManager.shared.postDataParamsWithoutAUth(endpoint:.updatePassword, params:convertModelToData(val:paramDoc) ?? Data(), type: SignUpOTPData.self)
           .sink { completion in
               self.showProgress = false
               
               switch completion {
               case .failure(let err as ResponseError):
                   self.showAlert = true
                   self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                   print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
               case .finished:
                   
                  
                  // self.showAlert = true
                  // self.alertTxt = "Finished with Success"
                   print("Finished")
               case .failure(let eror):
                   self.showAlert = true
                   self.alertTxt = "Error:\(eror.localizedDescription)"
                   print("Error:\(eror.localizedDescription)")
               }
           }
       
           receiveValue: { [weak self] modelValue in
             
               //let valModel = modelValue as SignUpOTPData
               self!.navTopasswordCreate = true
               self!.hasData = true
           }
           .store(in: &cancellables)
       }
    
    
   func postResendCode(par:[String:String]) {
       
       showProgress = true
       NetworkManager.shared.postDataWithoutAuth(endpoint:.reSendeVCode, params: createParam.createParam(par: par), type: SignUpOTPData.self)
           .sink { completion in
               self.showProgress = false
               
               switch completion {
               case .failure(let err as ResponseError):
                   self.showAlert = true
                   self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                   print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
               case .finished:
                   
                  
                  // self.showAlert = true
                  // self.alertTxt = "Finished with Success"
                   print("Finished")
               case .failure(let eror):
                   self.showAlert = true
                   self.alertTxt = "Error:\(eror.localizedDescription)"
                   print("Error:\(eror.localizedDescription)")
               }
           }
       
           receiveValue: { [weak self] modelValue in
             
             //  let valModel = modelValue as SignUpOTPData
               self!.navTopasswordCreate = true
               self!.hasData = true
            
           }
           .store(in: &cancellables)
       }
}
//
//
struct sendParamUpdatePassword: Decodable, Hashable {



    var email : String
    var resetCode : String
    var message : String
    var new_password : String
   



}
