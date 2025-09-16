//
//  VerifyOTP.swift
//  CareershipUX
//
//  Created by Apple on 14/08/2022.
//

import SwiftUI

struct OTPVerificationView: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @StateObject var viewModel = OTPVerificationViewModel()
    
    enum FocusPin {
        case  pinOne, pinTwo, pinThree, pinFour, pinFive, pinSix
    }

    @FocusState private var pinFocusState : FocusPin?
    @Binding var isBackToRoot: Bool
    
    @State var email: String = ""
    @State var otp1: String = ""
    @State var otp2: String = ""
    @State var otp3: String = ""
    @State var otp4: String = ""
    @State var otp5: String = ""
    @State var otp6: String = ""
    var isComingFromSignup: Bool = false
    
    var body: some View {
        ZStack {
            if isComingFromSignup {
                NavigationLink("", destination: PostOnboardingView(), isActive: $viewModel.navigateToNext)
            } else {
                NavigationLink("", destination: CreateNewPasswordView(isBackToRoot: $isBackToRoot,otp: viewModel.otp,email: email), isActive: $viewModel.navigateToNext)
            }
            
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
                
                Text("OTP Verification")
                    .font(.custom(CustomFontInter.Bold, size: 30))
                    .padding(.top,30)
                Text("Enter the verification code we just sent on your email address.")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .padding(.top,-10)
                
                
                otpPinTextField
                
                
                Button {
                    if otp1.isEmpty && otp2.isEmpty && otp3.isEmpty && otp4.isEmpty && otp5.isEmpty && otp6.isEmpty {
                        viewModel.showAlert = true
                        viewModel.alertTxt = "Please enter a valid OTP"
                    } else {
                        viewModel.otp = otp1 + otp2 + otp3 + otp4 + otp5 + otp6
                        if isComingFromSignup {
                            viewModel.postSignUpData(par: ["verification_code":viewModel.otp,"email": email])
                        } else {
                            viewModel.navigateToNext = true
                        }
                    }
                    
                } label: {
                    Text("Verify")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,30)
                
                Spacer()
                
                HStack {
                    Spacer()
                    HStack(spacing: 5.0) {
                        Text("Didn’t received code?")
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .foregroundColor(Color.black)
                        
                        //MARK: REGISTER ACCOUNT BUTTON
                        Button{
                            
                        } label: {
                            Text("Resend")
                                .font(.custom(CustomFontInter.Bold, size: 15))
                                .foregroundColor(ThemeColor.pink)
                        }
                    }
                    Spacer()
                }
            }
            .padding(.horizontal, 24)
            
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
    
    var otpPinTextField: some View {
        
        HStack{
            Group {
                TextField("", text: $otp1)
                    .modifier(OTPModifier(pin: $otp1))
                    .focused($pinFocusState, equals: .pinOne)
                    .onChange(of: otp1, perform: { newValue in
                        if newValue.count  > 0 {
                            pinFocusState = .pinTwo
                        }
                    })
                
                Spacer()
                
                TextField("", text: $otp2)
                    .modifier(OTPModifier(pin: $otp2))
                    .focused($pinFocusState, equals: .pinTwo)
                    .onChange(of: otp2, perform: { newValue in
                        if newValue.count  > 0 {
                            pinFocusState = .pinThree
                        } else if newValue.count == 0 {
                            pinFocusState = .pinOne
                        }
                    })
                
                Spacer()
                
                TextField("", text: $otp3)
                    .modifier(OTPModifier(pin: $otp3))
                    .focused($pinFocusState, equals: .pinThree)
                    .onChange(of: otp3, perform: { newValue in
                        if newValue.count  > 0 {
                            pinFocusState = .pinFour
                        } else if newValue.count == 0 {
                            pinFocusState = .pinTwo
                        }
                    })
                
                Spacer()
            }
            Group {
                TextField("", text: $otp4)
                    .modifier(OTPModifier(pin: $otp4))
                    .focused($pinFocusState, equals: .pinFour)
                    .onChange(of: otp4, perform: { newValue in
                        if newValue.count  > 0 {
                            pinFocusState = .pinFive
                        } else if newValue.count == 0 {
                            pinFocusState = .pinThree
                        }
                    })
                
                Spacer()
                
                TextField("", text: $otp5)
                    .modifier(OTPModifier(pin: $otp5))
                    .focused($pinFocusState, equals: .pinFive)
                    .onChange(of: otp5, perform: { newValue in
                        if newValue.count  > 0 {
                            pinFocusState = .pinSix
                        } else if newValue.count == 0 {
                            pinFocusState = .pinFour
                        }
                    })
                
                Spacer()
                
                TextField("", text: $otp6)
                    .modifier(OTPModifier(pin: $otp6))
                    .focused($pinFocusState, equals: .pinSix)
                    .onChange(of: otp6, perform: { newValue in
                        if newValue.count  > 0 {
                            UIApplication.shared.endEditing()
                        } else if newValue.count == 0 {
                            pinFocusState = .pinFive
                        }
                    })
            }
            
        }
        .padding(.top,17)
        .frame(maxWidth: .infinity)
        
    }
}

struct OTPVerificationView_Previews: PreviewProvider {
    static var previews: some View {
        OTPVerificationView(isBackToRoot: .constant(false))
    }
}


/*
struct ForgotOTPVerificationScrren: View {
    
    @State private var userOTP = ""
    @AppStorage("user_info") var appStorageUserInfo = Data()
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @StateObject private var viewModel = otpViewModel()
    
    var emailUser = SignUpData.init(status: "", statusCode:0, message: "", data: nil , error:  nil)
    
    init(){
        guard let valfrom = try?  JSONDecoder().decode(SignUpData.self, from: appStorageUserInfo) else {
            return
        }
        
        emailUser = valfrom
    }
   
    var btnBack = CustomBackButton()
    

    var body: some View {
        
        VStack{
            //MARK: Background and top nav back icon
            ZStack{
               
                
                Image("upper_lines")
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                
               
                
                }//:End of top lines and back button
            .ignoresSafeArea()
            
            //MARK: - Screen Content
        
           Group{
              
               //MARK: Title Texts
            Text("OTP Verification")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
               
            Text("Enter the verification code we just sent on your email address.")
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                .padding(.bottom)
           
               //MARK: Email Textfield
               
               CustomTextField(titleText: "Enter OTP", descriptionText: $userOTP)
                  
               
                }
            
            //MARK: Reset button
            
           Group{
               
               
               CustomButtonPink(buttonText: "Verify")
                   .padding()
               .onTapGesture {
                   
                   
                   
                  viewModel.postSignUpData(par: ["verification_code":userOTP,"email": emailUser.data?.user?.email ?? ""])
                   
                  
                   
               }
               NavigationLink("",destination:HomeScreen(),isActive: $viewModel.isActiveForLogin)
                   .isDetailLink(false)
               .alert(isPresented: $viewModel.showAlert) {
                       Alert(title: Text(viewModel.alertTxt))
                     }
               
               
               Spacer()
              
          
               
               
               
               HStack{
                   Text("Didn't received code?")
                       .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                   Text(" Resend")
                       .foregroundColor(ThemeColor.pink)
                       .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
               }
               .padding(.bottom,10)
                 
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
        .overlay {
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
            
           
        }
    
    }
}

struct ForgotOTPVerificationScrren_Previews: PreviewProvider {
    static var previews: some View {
        OTPVerificationScrren()
    }
}






import Foundation
import Combine

extension ForgotOTPVerificationScrren {
    
 @MainActor class otpViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     
     @Published var currentValue = SignUpOTPData.init(status: nil, statusCode: 0, message: nil, data: nil, error: nil)
     
     
     
//    @Published var hasData = false
//    @Published var isActiveForForgot = false
    @Published var isActiveForLogin = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
  
     
    func postSignUpData(par:[String:String]) {
        
        showProgress = true
        NetworkManager.shared.postDataWithoutAuth(endpoint:.OTPVerify, params: createParam.createParam(par: par), type: SignUpOTPData.self)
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
              
                let valModel = modelValue as SignUpOTPData
               
                self!.isHomeViewActive = true
              
                self!.isActiveForLogin = true
              
               
            }
            .store(in: &cancellables)
        }
}
}
*/
