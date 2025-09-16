//
//  LessonScreen.swift
//  CareershipUX
//
//  Created by Apple on 23/08/2022.
//

import SwiftUI
import Foundation
import AVKit
import WebKit

import SDWebImageSwiftUI




struct LessonScreen: View {
    
    
   // @Binding var lessonId : String?
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
    
    @StateObject var viewModel = lessonViewModel()
    
    @Binding var isCourseScreenActive : Bool
    
//    init(){
//
//    UITabBar.appearance().isHidden = true
//
//    }
    
    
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
                    
                    Text(dataToTraverse.videoDetail.title ?? "")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                        .offset(x:-10)
                    
                    
                    Text("")
                }
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
                
            }//:End of top lines and back button
            
            ScrollView{
                
                VStack{
                    
                    //MARK: - Intro Video
                    CustomYtPlayer.init(videoID:  dataToTraverse.videoDetail.link ?? "")
                   // CustomYtPlayer.init(FrString: Binding.constant(dataToTraverse.videoDetail.link ?? ""))
                    .frame(width: UIScreen.main
                        .bounds.width-20, height: 250, alignment: .center)
                    
                    
                    
                    Text("Transcript")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.large))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                    
                    //MARK: - Course Description
                    
                    LongText(dataToTraverse.videoDetail.videoDetailDescription ?? "",15)
                             
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    .lineLimit(12)
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                   
                }
                
                
            }
            Spacer()
            HStack{
                
            
                ZStack{
                 
                    Capsule()
                        .fill(Color("color_google"))
                       // .foregroundColor(ThemeColor.pink)
                        .padding(.vertical,10)
                        .padding(.trailing,10)
                    Text("Previous")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                        .foregroundColor(.black)
                }
                .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .leading)
                .onTapGesture {
                    self.presentationMode.wrappedValue.dismiss()
                }
               // .background(ThemeColor.pink)
               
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
                .frame(width: UIScreen.main.bounds.width*0.45, height: 70, alignment: .trailing)
                .onTapGesture {
                    viewModel.startQuiz = true
                }
                NavigationLink("",destination: StartQuizScreen( isCOurseDetailActive: $isCourseScreenActive),isActive: $viewModel.startQuiz)
                    .isDetailLink(false)
               
               // .background(ThemeColor.pink)
            }
            
            //.background(.black)
            .frame(width: UIScreen.main.bounds.width-20, height: 80, alignment: .bottom)
            .padding(.bottom,1)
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
      //  .navigationBarItems(leading: btnBack)
        
        .overlay {
            //            if (viewModel.showProgress)
            //            {
            //                ShadowedProgressViews()
            //            }
            
        }
//        .alert(isPresented: $viewModel.showAlert)
//        {
//            Alert(title: Text(viewModel.alertTxt))
//        }
        
    }
  
}


//struct LessonScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        LessonScreen(isCourseScreenActive: Binding.constant(true))
//    }
//}

