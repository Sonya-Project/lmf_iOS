//
//  ForgotPasswordRequestScreen.swift
//  CareershipUX
//
//  Created by Apple on 03/08/2022.
//

import SwiftUI

struct OTPVerificationScreen: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    enum FocusPin {
        case  pinOne, pinTwo, pinThree, pinFour
    }

    @FocusState private var pinFocusState : FocusPin?
    //@Binding var isBackToRoot: Bool
    
    @State var otp1: String = ""
    @State var otp2: String = ""
    @State var otp3: String = ""
    @State var otp4: String = ""
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                
                Button {
                    presentationMode.wrappedValue.dismiss()
                } label: {
                    
                    Image("icon_back")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .padding(12)
                        .frame(width: 40,height: 40)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
//                                .fill(Color("color_icon_back"))
                                .foregroundColor(Color.gray)
                        )
                }
            }
        }
    }
}


struct OTPVerificationScreen_Previews: PreviewProvider {
    static var previews: some View {
        OTPVerificationScreen()
    }
}


/*
struct OTPVerificationScrren: View {
    
    @State private var userOTP = ""
    @AppStorage("user_info") var appStorageUserInfo = Data()
    
    @StateObject private var viewModel = otpViewModel()
    
    var emailUser = User()
    
    init(){
        guard let valfrom = try?  JSONDecoder().decode(User.self, from: appStorageUserInfo) else {
            return
        }
        
        emailUser = valfrom
    }
   
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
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
                   
                   
                   
                  viewModel.postSignUpData(par: ["verification_code":userOTP,"email": emailUser.email ?? ""])
                   
                  
                   
               }
               NavigationLink("",destination:InterestScreen(),isActive: $viewModel.isActiveForLogin)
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

struct OTPVerificationScrren_Previews: PreviewProvider {
    static var previews: some View {
        OTPVerificationScrren()
    }
}






import Foundation
import Combine

extension OTPVerificationScrren {
    
 @MainActor class otpViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
  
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
               
               
              
                self!.isActiveForLogin = true
              
               
            }
            .store(in: &cancellables)
        }
}
}

// MARK: - HomeList
struct SignUpOTPData: Codable {
    let status:String?
    let statusCode:Int?
    let message:String?
    let data:String?
    let error:String?

}

*/

// MARK: - HomeList
struct SignUpOTPData: Codable {
    let status:String?
    let statusCode:Int?
    let message:String?
    let data:String?
    let error:String?

}
