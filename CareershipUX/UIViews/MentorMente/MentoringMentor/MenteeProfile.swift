//
//  MenteeProfile.swift
//  CareershipUX
//
//  Created by Apple on 08/09/2022.
//

import Foundation

import SwiftUI
import SDWebImageSwiftUI

struct MenteeProfile: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Environment(\.openURL) var openURL
    let layoutCourse = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    var currentValue:MenteeRequest
    
   // var btnBack = CustomBackButton()
   
   @StateObject var viewModel = menteeViewModel()
   
   @Binding var currentBackStatus : Bool
    @Binding var justSHowBottom:Bool
    var paramOb = postConnectResponse.init(status: "reject", id: "")
    
   var body: some View {
       
       VStack{
          
           NavBarTitleView.init(currentTitle:Binding.constant("Mentee Profile"))
           
           
           
           ScrollView{
               
               Group{
               ZStack{
                   
                   WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\("")"))
                   // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
                  .onSuccess { image, data, cacheType in
                      // Success
                      // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
                  }
                  .resizable()
               // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
                  .placeholder(Image(systemName: "photo"))
               // Placeholder Image
                  // Supports ViewBuilder as well
                  .placeholder {
                      Rectangle().foregroundColor(.gray)
                  } // Activity Indicator
                  .transition(.fade(duration: 0.5))
                  .scaledToFit()
                  .clipShape(Circle())
                 // Fade Transition with duration
                  .padding(.top,5)
                  .shadow(color: Color("color_shadow"),radius: 5)
                  .frame(width:(UIScreen.main.bounds.width-100)/2, height: ((UIScreen.main.bounds.width-100)/2))
                   
                   
                   //follow linkedin icon
                   HStack{
                   ZStack{
                       
                       Capsule()
                           .fill(ThemeColor.pink)
                           //.foregroundColor(ThemeColor.pink)
                           .padding(.vertical,5)
                           .padding(.trailing,5)
                       
                       Text("Follow")
                           .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                           .foregroundColor(.white)
                       
                   }
                   .frame(width: 100, height: 40, alignment: .leading)
                   .onTapGesture {
                       openURL(URL(string: dataToTraverse.menteeRe.menteeRequestForm?.linkedURL ?? "")!)
                   }
                   }
                   .frame(width:UIScreen.main.bounds.width-40, height: ((UIScreen.main.bounds.width-100)/2),alignment: .topTrailing)
               }
               .frame(width:UIScreen.main.bounds.width-40, height: ((UIScreen.main.bounds.width-100)/2))
               
                   Text(dataToTraverse.menteeRe.menteeRequestForm?.fullName ?? "")
                   .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.large))
                   .multilineTextAlignment(.center)
                   .lineLimit(2)
                   .foregroundColor(.black)
                   .frame(width:UIScreen.main.bounds.width-80)
               
               
           HStack{
               Text(dataToTraverse.menteeRe.menteeRequestForm?.industry ?? "")
                   .foregroundColor(Color("color_text_gray"))
                   .lineLimit(1)
                   .padding(.horizontal,5)
                   .minimumScaleFactor(0.5)
                   .background(
                               RoundedRectangle(cornerRadius: 8)
                                   .stroke(Color("color_mentor_skill"), lineWidth: 2)
                               
                           )
                   .background(Color("color_mentor_skill"))
                   .multilineTextAlignment(.leading)
                   .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
            
           }
           .frame(width:UIScreen.main.bounds.width-80)
               
             
        HStack{

            ZStack {

               Circle()
               .cornerRadius(12)
               .foregroundColor(Color.white)
               .frame(width: 25, height: 25, alignment: .center)

               Image("icon_edu")
               .resizable()
               .scaledToFill()
               .padding(.vertical,12)
               .frame(width: 15, height: 15, alignment: .center)

               }
               .frame(alignment: .leading)
               .shadow(color: Color("color_shadow"),radius: 5)

            Text(dataToTraverse.menteeRe.menteeRequestForm?.industry ?? "")
               .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
               .frame(alignment: .leading)
            
           
            
            ZStack {

            Circle()
            .cornerRadius(12)
            .foregroundColor(Color.white)
            .frame(width: 25, height: 25, alignment: .center)

            Image("icon_job")
            .resizable()
            .scaledToFill()
            .padding(.vertical,12)
            .frame(width: 15, height: 15, alignment: .center)

            }
            .frame(alignment: .leading)
            .shadow(color: Color("color_shadow"),radius: 5)

            Text(dataToTraverse.menteeRe.menteeRequestForm?.currentlyDo ?? "")
            .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
            .frame(alignment: .leading)
            

               }
               .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
               .offset(x:-15)
               
               
               HStack{

                   ZStack {

                      Circle()
                      .cornerRadius(12)
                      .foregroundColor(Color.white)
                      .frame(width: 25, height: 25, alignment: .center)

                      Image("icon_calendar")
                      .resizable()
                      .scaledToFill()
                      .padding(.vertical,12)
                      .frame(width: 13, height: 13, alignment: .center)

                      }
                      .frame(alignment: .leading)
                      .shadow(color: Color("color_shadow"),radius: 5)
                   
                   Text(dataToTraverse.menteeRe.menteeRequestForm?.country ?? "")
                      .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                      .frame(alignment: .leading)
                   
                  
                   
                   ZStack {

                   Circle()
                   .cornerRadius(12)
                   .foregroundColor(Color.white)
                   .frame(width: 25, height: 25, alignment: .center)

                   Image("icon_time")
                   .resizable()
                   .scaledToFill()
                   .padding(.vertical,12)
                   .frame(width: 15, height: 15, alignment: .center)

                   }
                   .frame(alignment: .leading)
                   .shadow(color: Color("color_shadow"),radius: 5)

                   
                   Text("3 Months")
                   .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                   .frame(alignment: .leading)
                   

                      }
                      .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                      .offset(x:15)
               }
               //end of personal info
               Group{
                   
                   Text("About \(dataToTraverse.menteeRe.menteeRequestForm?.fullName ?? "")")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                       .padding(.top,5)
                   
                   LongText(dataToTraverse.menteeRe.menteeRequestForm?.ethnicity ?? "",4)
                       .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                   //.lineLimit(5)
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                   
            
                   
                   
                   
                   
                   Text("Support:\( dataToTraverse.menteeRe.menteeRequestForm?.support ?? "")")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                       .padding(.top,5)
                   
//                   LongText(currentValue.mentoringGuide ?? "",4)
//                       .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//                   //.lineLimit(5)
//                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
//
                   
                   
//               Text("Terms and Condition")
//                   .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
//                   .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
//                   .padding(.top,5)
//
//               LongText(currentValue.termsCondition ?? "",4)
//                   .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
//               //.lineLimit(5)
//                   .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
               }
           }
           
           if !justSHowBottom
           {
               HStack{
               ZStack{
                   
                   Capsule()
                       .fill(Color("color_blue"))
                       //.foregroundColor(ThemeColor.pink)
                       .padding(.vertical,10)
                       .padding(.trailing,10)
                
                   
                   Text("Accept")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .foregroundColor(.white)
                       .onTapGesture {
                          
                          
                           viewModel.postConnectResult(par: postConnectResponse.init(status: "approve", id:dataToTraverse.menteeRe.id?.description ?? "" ))
                          
                       }
                 
               }
               .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .trailing)
                   
                   ZStack{
                       
                       Capsule()
                           .fill(ThemeColor.pink)
                           //.foregroundColor(ThemeColor.pink)
                           .padding(.vertical,10)
                           .padding(.trailing,10)
                    
                       
                       Text("Reject")
                           .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                           .foregroundColor(.white)
                           .onTapGesture {
                               
                              
                               
                               viewModel.postConnectResult(par: postConnectResponse.init(status: "rejected", id:dataToTraverse.menteeRe.id?.description ?? "" ))
                              
                           }
                     
                   }
                   .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .trailing)
                   
               }
               .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
       }
           
           
        //           .alert(isPresented: $viewModel.showAlert)
//           {
//               Alert(title: Text(viewModel.alertTxt))
//           }
         
              
           
        
       }
       .onAppear(){
          
          // viewModel.getCurrentVideoQuiz()
          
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
                      
                      Text("Your request has been successfull .Please click next to continue")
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
                              Text("Next")
                                  .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                  .foregroundColor(.white)
                              
                          }
                          .frame(width: UIScreen.main.bounds.width*0.65, height: 60, alignment: .trailing)
                          .onTapGesture {
                              self.presentationMode.wrappedValue.dismiss()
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
           Alert(title: Text(viewModel.alertTxt))
       }
       
       
   }
    @Environment(\.dismiss) private var dismiss

}

struct MenteeProfile_Previews: PreviewProvider {
    static var previews: some View {
        MentorProfile(currentValue: Datum.init(id: 0, fullName: "", email: "", ethnicity: "", identify: "", currentlyDo: "", country: "", linkedURL: "", industry: "", support: "", currentlyWork: "", programme: "", university: "", instructor: "", lastDate: "", duration: "", bio: "", mentoringGuide: "", termsCondition: "", image: "", status: "", userID: 0, createdAt: "", updatedAt: "", videos: nil), justSHowBottom: Binding.constant(false), currentBackStatus: Binding.constant(false))
    }
}



import Combine


extension MenteeProfile {
    
 @MainActor class menteeViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @Published var gotoLesson = false
    
     
     
     @Published var urlString = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    // @Published var currentValue = QuizUpdateModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
     //    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
     @Published var hasData = false
//    @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
     
     
     func postConnectResult(par:postConnectResponse){
         
         self.showProgress = true
         
         var paramDoc = ["id":par.id,"status":par.status]

         
         NetworkManager.shared.postDataWithAuth(endpoint: .updateMenteeConnectRequests, params:convertModelToData(val:paramDoc) ?? Data(), type: MenteeConnectResponseData.self)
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
               
                 
                 
                    let valModel = modelValue as MenteeConnectResponseData
                
                 self!.hasData = true
                 
                 
                 
               //  self!.isActiveForVerification = true
                 //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                 //self?.appStorageUserInfo = modelData
                 //self?.appAuthToken = valModel.data?.authentication ?? ""
         
               //  self!.currentValue = valModel
                 
                 
                
                      
                
                      
                  
                 
                
             }
             .store(in: &cancellables)

     }
     
}
}

struct postConnectResponse: Encodable,Decodable,Hashable {
    var status: String
    var id:String
}


struct MenteeConnectData: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: String?
    let error: JSONNull?
}


struct MenteeConnectResponseData: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: ActualResult?
    let error: JSONNull?
}

struct ActualResult: Encodable,Decodable,Hashable {
    let created_at: String?
    let id: Int?
    let mentee_request_id:Int?
    let mentor_request_id:Int?
    let status: String?
    let updated_at: String?
 
}
