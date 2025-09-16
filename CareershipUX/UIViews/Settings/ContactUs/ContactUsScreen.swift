//
//  ContactUsScreen.swift
//  CareershipUX
//
//  Created by Apple on 09/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI

struct ContactUsScreen: View {
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
    
    @StateObject var viewModel = contactViewModel()
    @State var email = ""
    @State var phNumber = ""
    @FocusState private var textFieldIsFocused:Bool
    @State var txtmment:String
    
    
    var body: some View {
        
        VStack{
            ZStack{
                Image("upper_lines")
                    .scaledToFill()
                    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                    .ignoresSafeArea()
                HStack{
                    
                    CustomBackButton()
                        .frame( alignment: .leading)
                        .padding(.leading,10)
                    
                    Text("Contact Us")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                        .offset(x:-10)
                    
                    Text("")
                }
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                
            }//:End of top lines and back button
            
            ScrollView{
              
            
                
                CustomTextField.init(titleText: "Email", descriptionText: $email)
                
                ZStack{
                    
                    TextEditor( text: $txtmment)
                        
                        .multilineTextAlignment(.leading)
                        .lineLimit(10)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .focused($textFieldIsFocused)
                        .frame(width: UIScreen.main.bounds.width-60, height: 400, alignment: .center)
                  
                }
                .frame(width: UIScreen.main.bounds.width-60, height: 400, alignment: .center)
                .background(.white)
                .cornerRadius(18)
               
                
                CustomButtonPink.init(buttonText: "Submit")
                    .onTapGesture {
                        if txtmment.count < 1
                        {
                            viewModel.showAlert = true
                            viewModel.alertTxt = "Please add some reason to contact"
                            return
                        }
                        if email.count < 1
                        {
                            viewModel.showAlert = true
                            viewModel.alertTxt = "Please add email ID"
                            return
                        }
                        
                       
                        
                        viewModel.sendEMail(emailID: email, dscrptn: txtmment)
                    }
            }
            Spacer()
    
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

struct ContactUsScreen_Previews: PreviewProvider {
    static var previews: some View {
        ContactUsScreen( txtmment: "")
    }
}





import Foundation
import Combine



extension ContactUsScreen{
    
        
        @MainActor class contactViewModel: ObservableObject {
            @AppStorage ("auth_token") var auth_token = ""
            
            private var cancellables = Set<AnyCancellable>()
            
            @Published var currentUser = userProfielModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil, userInterestTags: nil)
            
            @Published var showProgress = false
            @Published var showAlert = false
            @Published var alertTxt = ""
            @Published var hasData = false
            @Published var isActiveForCourseDetail = false

           
            @Published var name = ""
            @Published var email = ""
            @Published var phNumber = ""
            
          //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
          //  @AppStorage("auth_token") var appAuthToken = ""
            @AppStorage("user_info") var appStorageUserInfo = Data()
            
            
            func sendEMail(emailID:String,dscrptn:String){
                
                self.showProgress = true
                
                var paramDoc = ["email":emailID,"description":dscrptn]

                
                NetworkManager.shared.postDataWithAuth(endpoint: .sendEMail, params:convertModelToData(val:paramDoc) ?? Data(), type: genericModel.self)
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
                      
                        
                        
                           let valModel = modelValue as genericModel
                       
                        self!.hasData = true
                        self!.showAlert = true
                        self!.alertTxt = "Email Sent"
                        //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                        //self?.appStorageUserInfo = modelData
                        //self?.appAuthToken = valModel.data?.authentication ?? ""
                
                      //  self!.currentValue = valModel
                        
                        
                       
                             
                       
                             
                         
                        
                       
                    }
                    .store(in: &cancellables)

            }
            
        }
            
           
    }
    

//
struct genericModel:Encodable,Decodable,Hashable
{
        let status: String?
        let statusCode: Int?
        let message: String?
}
//
