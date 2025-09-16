//
//  FeedbackScreen.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import SwiftUI

struct FeedbackScreen: View {
    
     @Binding var lessonId : String?
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @FocusState private var textFieldIsFocused:Bool
    
    var btnBack = CustomBackButton()
    
    @StateObject var viewModel = feedbackViewModel()
    
    @Binding var isCOurseDetailActive : Bool
    
    @Binding var homeOrnot : Bool
    
//    init(){
//    UITabBar.appearance().isHidden = true
//    }
    
    @State var txtmment:String
    
    @State var ratingV:Int

    
    
    var body: some View {
        
        VStack{
           
            NavTitleWithoutBack.init(currentTitle:Binding.constant("Leave Feedback"))
            
            //Binding.constant(//viewModel.currentValue.data?.quiz[0].mainTitle ?? ""))
                
            
            ScrollView{
                VStack{
                   
                  
                    
                        Text("Course Completed")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                        .padding(.top,10)
                    
                    //MARK: - Start Button
                    
             
                    Text("Congratulations! You have Successfully completed the course.")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                        .padding(.top,10)
                    
                        Text("Please leave feedback for the mentor to help improve the course.")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                      
                    Text("Rating")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                        .padding(.top,10)
                    
                    
                    HStack{
                        Image(ratingV>0 ? "icon_rating_selected":"icon_rating_unselected")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25 , height: 25, alignment: .leading)
                            .onTapGesture {
                                ratingV = 1
                            }
                        
                        
                        Image(ratingV>1 ? "icon_rating_selected":"icon_rating_unselected")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25 , height: 25, alignment: .leading)
                            .onTapGesture {
                                ratingV = 2
                            }

                        Image(ratingV>2 ? "icon_rating_selected":"icon_rating_unselected")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25 , height: 25, alignment: .leading)
                            .onTapGesture {
                                ratingV = 3
                            }

                        Image(ratingV>3 ? "icon_rating_selected":"icon_rating_unselected")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25 , height: 25, alignment: .leading)
                            .onTapGesture {
                                ratingV = 4
                            }

                        Image(ratingV>4 ? "icon_rating_selected":"icon_rating_unselected")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 25 , height: 25, alignment: .leading)
                            .onTapGesture {
                                ratingV = 5
                            }

                        Spacer()

                    }
                    .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                    
                    Text("Commet")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-40, alignment: .leading)
                        .padding(.top,10)
              
                    ZStack{
                        
                        TextEditor( text: $txtmment)
                            
                            .multilineTextAlignment(.leading)
                            .lineLimit(10)
                            .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                            .focused($textFieldIsFocused)
                            .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                      
                     
                    }
                    .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                    .background(.white)
                    .cornerRadius(18)
                
            
                        Spacer()
                 
                
                }
                    
                }
            ZStack{
                
                Capsule()
                    .fill(Color.blue)
                    //.foregroundColor(ThemeColor.pink)
                    .padding(.vertical,10)
                    .padding(.trailing,10)
                
                Text("Submit")
                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                    .foregroundColor(.white)
                
            }
            .onTapGesture {
                
               //  goToNext=true
                
               //  dataToTraverse.modelQuiz = viewModel.currentValue.data?.quiz ?? [QuizElement.init(id: 0, title: "", mainTitle: "", passingMarks: "", perMcqsMarks: "", totalMarks: "", question: "", videoID: 0, videoDetailID: 0, courseID: 0, adminID: 0, createdAt: "", updatedAt: "", quizMcqs: nil)]
                
                let postRes = postDFeedbackModel.init(video_id: 0, feedback: "other", rating: ratingV.description, description: txtmment)
                
                viewModel.postfeedbackResult(par: postRes)
               
                // isCOurseDetailActive = false
                
                    if homeOrnot
                    {
                        NavigationUtil.popToRootView()
                    }
                    else
                    {
                        isCOurseDetailActive = false
                        NavigationUtil.popToRootView()
                    }
                
            }
            .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
           
           // NavigationLink("",destination:MentoringFormABout2(),isActive: $goToNext)
               
            
         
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
//            if ( $viewModel.showAlert) {
//                Alert(title: Text(viewModel.alertTxt))
//            }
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

//struct FeedbackScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        FeedbackScreen(lessonId: Binding.constant("1"), isCOurseDetailActive: Binding.constant(true),homeOrnot: Binding.constant(true), txtmment:"1",ratingV:1)
//    }
//}






import Combine
extension FeedbackScreen {
    
 @MainActor class feedbackViewModel: ObservableObject {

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
     
    
     var sinkClosureBlock: (()->())?
     
     func postfeedbackResult(par:postDFeedbackModel){
         
         self.showProgress = true
         
         var paramDoc = ["video_id":(dataToTraverse.videoDetail.videoID ?? 0).description,
                         "feedback":par.feedback,
                         "description":par.description,
                         "rating":par.rating
         ]

         
         NetworkManager.shared.postDataWithAuth(endpoint: .postFeedbackResult, params:convertModelToData(val:paramDoc) ?? Data(), type: dataObjDetail.self)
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
               
               
                 
                let valModel = modelValue as dataObjDetail
                
                 //self!.isActiveForVerification = true
 //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //                self?.appStorageUserInfo = modelData
 //                self?.appAuthToken = valModel.data?.authentication ?? ""
         
               //  self!.currentValue = valModel
                 
             }
             .store(in: &cancellables)
             
     }
     
}
}


struct postDFeedbackModel:Encodable,Decodable,Hashable {
var video_id:Int
//user_id:1
var feedback:String
    var rating: String
var description:String
}

struct recFeedbackModel:Encodable,Decodable,Hashable {
var error:JSONNull?
var message:String?
var status: String?
var statusCode:String?
    var data:dataObjDetail?
}

struct dataObjDetail:Encodable,Decodable,Hashable {
    var created_at:String?
    var description:String?
    var feedback:String?
    var id :Int?
    var rating:Int?
    var updated_at:String?
    var user_id:Int?
    var video_id:Int?

}

