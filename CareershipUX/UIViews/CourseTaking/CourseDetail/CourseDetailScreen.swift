//
//  CourseDetailScreen.swift
//  CareershipUX
//
//  Created by Apple on 18/08/2022.
//

import SwiftUI
import Foundation
import AVKit
import WebKit

import SDWebImageSwiftUI


struct CourseDetailScreen: View {
    
    @StateObject var viewModel = courseDetailViewModel()
  
    var courseId = ""
  
    
    var btnBack = CustomBackButton()
    
    let layoutYouLearn = [
        GridItem(.fixed(70))
    ]
    
    init(_ id:String = "0"){
        courseId = id
        UITabBar.appearance().isHidden = true
    }
    
    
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
                    
                    Text("Course Details")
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
            
            if viewModel.hasData{
                        
     
                CustomYtPlayer.init(videoID: viewModel.urlString)
                   .frame(width: UIScreen.main.bounds.width-20, height: 250, alignment: .center)
                        
            }
                    
                    
                    Text(dataToTraverse.courseObjFromList.courseName ?? "")
                        .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.large))
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                    
                    //MARK: - Course Description
                    
                    LongText(viewModel.currentValue.dataObj?.getVideos().videoDescription ?? "",3)
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    //.lineLimit(5)
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                    
                    
                    Group{
                 HStack{
                            Text("Category")
                                .foregroundColor(Color("color_text_gray"))
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                .multilineTextAlignment(.center)
                            Spacer()
                            
                            Text(dataToTraverse.courseObjFromList.categoryName ?? "")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .frame(alignment: .trailing)
                            
                        }
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        Divider()
                            .frame(width: UIScreen.main.bounds.width-40, alignment: .center)
                 HStack{
                            Text("Required Level")
                                .foregroundColor(Color("color_text_gray"))
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.small))
                                .multilineTextAlignment(.center)
                            Spacer()
                            
                     Text(viewModel.currentValue.dataObj?.getVideos().requiredLevel ?? "")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .frame(alignment: .trailing)
                        }
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                        
                
    //MARK: - Course Include
                        
VStack{

Text("Course Includes")
.font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
.frame(width: UIScreen.main.bounds.width-20,alignment: .leading)

HStack{

   
ZStack {
    
Rectangle()
    .cornerRadius(12)
    .foregroundColor(Color("background_text"))
    .frame(width: 42, height: 42, alignment: .center)

Image("icon_camera")
    .resizable()
    .scaledToFit()
    .padding(.vertical,12)
    .frame(width: 40, height: 40, alignment: .center)
    
}
.frame(alignment: .leading)
.shadow(color: Color("color_shadow"),radius: 5)

    if viewModel.hasData{
    
        Text("0\(viewModel.currentValue.dataObj?.getVideos().videoCount ?? 0) Lessons")
.font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
.frame(alignment: .leading)
   
    }

}
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)


HStack{

   
ZStack {
    
Rectangle()
    .cornerRadius(12)
    .foregroundColor(Color("background_text"))
    .frame(width: 42, height: 42, alignment: .center)

Image("icon_watch")
    .resizable()
    .scaledToFit()
    .padding(.vertical,12)
    .frame(width: 40, height: 40, alignment: .center)
    
}
.frame(alignment: .leading)
.shadow(color: Color("color_shadow"),radius: 5)

    Text(viewModel.currentValue.dataObj?.getVideos().duration ?? "")
.font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
.frame(alignment: .leading)


}
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)


HStack{

   
ZStack {
    
Rectangle()
    .cornerRadius(12)
    .foregroundColor(Color("background_text"))
    .frame(width: 42, height: 42, alignment: .center)

Image("icon_language")
    .resizable()
    .scaledToFit()
    .padding(.vertical,12)
    .frame(width: 40, height: 40, alignment: .center)
    
}
.frame(alignment: .leading)
.shadow(color: Color("color_shadow"),radius: 5)

Text("English")
.font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
.frame(alignment: .leading)


}
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)


}
.padding(.top,5)
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                     //End of Course Includes
  
                        
            
//MARK: - You’ll Achieve
                        
VStack
{


Text("You’ll Achieve")
.font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
.frame(width: UIScreen.main.bounds.width-20,alignment: .leading)


HStack{

ZStack{

Image("icon_comic1")
.transition(.fade(duration: 0.5))
.scaledToFill()
.frame(width:  50,height:50 , alignment: .center)
.cornerRadius(10)


.cornerRadius(10)
}
.frame(width:  70,height:70 , alignment: .leading)
.padding(.leading,10)
.shadow(color: Color("color_shadow"),radius: 5)

VStack{

HStack{
Text(viewModel.currentValue.dataObj?.getVideos().achieveTitle ?? "")
.foregroundColor(.black)
.lineLimit(2)
.multilineTextAlignment(.leading)
.font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
.frame( alignment: .leading)
Spacer()
}


HStack{
Text(viewModel.currentValue.dataObj?.getVideos().achieveDescription ?? "")
.foregroundColor(Color("color_text_gray"))
.lineLimit(3)
.multilineTextAlignment(.leading)
.font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
Spacer()
}
.padding(.bottom,1)




}
.frame( height:80,alignment: .leading)
}
.background(Color("background_text"))
.cornerRadius(10)
.shadow(color: Color("color_shadow"),radius: 5)
.frame(width:UIScreen.main.bounds.width-20, height:80,alignment: .leading)


HStack
{

ZStack{

Image("icon_medal1")
.transition(.fade(duration: 0.5))
.scaledToFill()
.frame(width:  50,height:50 , alignment: .center)
.cornerRadius(10)


.cornerRadius(10)
}
.frame(width:  70,height:70 , alignment: .leading)
.padding(.leading,10)
.shadow(color: Color("color_shadow"),radius: 5)

VStack{

HStack{
Text(viewModel.currentValue.dataObj?.getVideos().certificateTitle ?? "")
.foregroundColor(.black)
.lineLimit(2)
.multilineTextAlignment(.leading)
.font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
.frame( alignment: .leading)
Spacer()
}


HStack{
Text(viewModel.currentValue.dataObj?.getVideos().certificateDescription ?? "")
.foregroundColor(Color("color_text_gray"))
.lineLimit(3)
.multilineTextAlignment(.leading)
.font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
Spacer()
}
.padding(.bottom,1)




}
.frame( height:80,alignment: .leading)
}
.background(Color("background_text"))
.cornerRadius(10)
.shadow(color: Color("color_shadow"),radius: 5)
.frame(width:UIScreen.main.bounds.width-20, height:80,alignment: .leading)



}
.padding(.top,5)
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
//ENd of Youll achieve

                        
//MARK: - You’ll Learn
  
VStack{

Text("You’ll Learn")
.font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
.frame(width: UIScreen.main.bounds.width-20,alignment: .leading)

    
  
ForEach(viewModel.currentValue.dataObj?.getVideos().youWillLearn?.dataArr ?? [String](),id:\.self)
{
        valO in
        
       
        HStack{

        ZStack {

        Circle()
        .cornerRadius(12)
        .foregroundColor(ThemeColor.pink)
        .frame(width: 42, height: 42, alignment: .center)

        Image("icon_scholar")
        .resizable()
        .scaledToFit()
        .padding(.vertical,12)
        .frame(width: 40, height: 40, alignment: .center)

        }
        .frame(alignment: .leading)
        .shadow(color: Color("color_shadow"),radius: 5)

            Text(valO)
        .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
        .frame(alignment: .leading)

        }
        .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)

      Divider()

}
  
}
.padding(.top,5)
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
 //End of You’ll Learn

  
                    //MARK: - Instructors
//VStack
//{
//
//
//Text("Instructors")
//.font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
//.frame(width: UIScreen.main.bounds.width-20,alignment: .leading)
//
//
//HStack{
//
//
//
//ZStack{
//
//    ZStack{
//        Circle()
//            .cornerRadius(18)
//            //.shadow(color: Color("color_shadow"),radius: 5)
//            .foregroundColor(ThemeColor.background)
//
//        Circle()
//            .cornerRadius(18)
//           // .shadow(color: Color("color_shadow"),radius: 5)
//            .foregroundColor(Color("background_text"))
//
//        WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\("")"))
//           // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
//           .onSuccess {
//               image, data, cacheType in
//               // Success
//               // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
//           }
//           .resizable()
//            // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
//           .placeholder(Image(systemName: "photo")) // Placeholder Image
//            // Supports ViewBuilder as well
//           .placeholder {
//             //  Rectangle().foregroundColor()
//           }
//           .indicator(.activity) // Activity Indicator
//           .transition(.fade(duration: 0.5))
//           .scaledToFill()
//            .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
//            .clipShape(Circle())
//
//    }
//
//    .frame(width:  65,height:65 , alignment: .center)
//      }
//.background(.white)
//.clipShape(Circle())
//.frame(width:  70,height:70 , alignment: .leading)
//.padding(.leading,10)
//.shadow(color: Color("color_shadow"),radius: 5)
//
//VStack{
//
//HStack{
//Text("Katherine Escobar")
//.foregroundColor(.black)
//.lineLimit(2)
//.multilineTextAlignment(.leading)
//.font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
//.frame( alignment: .leading)
//Spacer()
//}
//
//
//HStack{
//Text("Lead MOOC Instructor")
//.foregroundColor(Color("color_text_gray"))
//.lineLimit(1)
//.multilineTextAlignment(.leading)
//.font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
//Spacer()
//}
//
//    HStack{
//    Text("High Tech High Graduate School of Education")
//    .foregroundColor(Color("color_blue"))
//    .lineLimit(2)
//    .multilineTextAlignment(.leading)
//    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
//    .frame(width:UIScreen.main.bounds.width/2, alignment: .leading)
//    Spacer()
//    }
//.padding(.bottom,1)
//
//
//
//
//}
//.frame( height:80,alignment: .leading)
//}
////.background(Color("background_text"))
//.cornerRadius(10)
//.shadow(color: Color("color_shadow"),radius: 5)
//.frame(width:UIScreen.main.bounds.width-20, height:80,alignment: .leading)
//
//
//HStack
//    {
//
//
//
//    ZStack{
//
//        ZStack{
//            Circle()
//                .cornerRadius(18)
//                //.shadow(color: Color("color_shadow"),radius: 5)
//                .foregroundColor(ThemeColor.background)
//
//            Circle()
//                .cornerRadius(18)
//               // .shadow(color: Color("color_shadow"),radius: 5)
//                .foregroundColor(Color("background_text"))
//
//            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\("")"))
//               // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
//               .onSuccess {
//                   image, data, cacheType in
//                   // Success
//                   // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
//               }
//               .resizable()
//                // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
//               .placeholder(Image(systemName: "photo")) // Placeholder Image
//                // Supports ViewBuilder as well
//               .placeholder {
//                   //       Rectangle().foregroundColor(.random())
//               }
//               .indicator(.activity) // Activity Indicator
//               .transition(.fade(duration: 0.5))
//               .scaledToFill()
//                .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
//                .clipShape(Circle())
//
//        }
//
//        .frame(width:  65,height:65 , alignment: .center)
//          }
//    .background(.white)
//    .clipShape(Circle())
//    .frame(width:  70,height:70 , alignment: .leading)
//    .padding(.leading,10)
//    .shadow(color: Color("color_shadow"),radius: 5)
//
//    VStack{
//
//    HStack{
//    Text("Semantha Roberts")
//    .foregroundColor(.black)
//    .lineLimit(2)
//    .multilineTextAlignment(.leading)
//    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
//    .frame( alignment: .leading)
//    Spacer()
//    }
//    .onTapGesture {
//
//    }
//
//
//        HStack{
//        Text("Lead MOOC Instructor")
//        .foregroundColor(Color("color_text_gray"))
//        .lineLimit(1)
//        .multilineTextAlignment(.leading)
//        .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
//        Spacer()
//        }
//
//            HStack{
//            Text("High Tech High Graduate School of Education")
//            .foregroundColor(Color("color_blue"))
//            .lineLimit(2)
//            .multilineTextAlignment(.leading)
//            .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
//            .frame(width:UIScreen.main.bounds.width/2, alignment: .leading)
//            Spacer()
//            }
//
//
//
//    }
//
//    .frame( height:80,alignment: .leading)
//    }
//    //.background(Color("background_text"))
//    .cornerRadius(10)
//    .shadow(color: Color("color_shadow"),radius: 5)
//    .frame(width:UIScreen.main.bounds.width-20, height:80,alignment: .leading)
//
//
//}
//.padding(.top,5)
//.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
////ENd of Instructors
                        
            //MARK: - Lessons
                        
VStack
{


Text("Modules")
.font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
.frame(width: UIScreen.main.bounds.width-20,alignment: .leading)

    if viewModel.hasData{
    ForEach(0..<(viewModel.currentValue.dataObj?.getVideos().videoDetails?.count ?? 0))
     {
        val0 in

 Text("Lesson \(val0+1)")
 .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
 .frame(width: UIScreen.main.bounds.width-20,alignment: .leading)
 .padding(.top,5)
     
         switch val0{
         case 0 :
             
             LessonViewCourseDetail(val0: Binding.constant(val0), currentValue:Binding.constant( viewModel.currentValue))
             
                 .onTapGesture {
                          
                     dataToTraverse.videoDetail = viewModel.currentValue.dataObj?.getVideos().videoDetails?[val0] ?? VideoDetail.init(id: 0, link: "", title: "", videoDetailDescription: "", type: "", quiz_result: "", videoID: 0, createdAt: "", updatedAt: "")
                  
                  viewModel.gotoLesson = true
                          
            }
            
         default:
             
            
           
             if (viewModel.currentValue.dataObj?.getVideos().videoDetails?.count ?? 0 >= 1)
             {
                 let currentVal:String? = viewModel.currentValue.dataObj?.getVideos().videoDetails?[(val0-1)].quiz_result
                 
                 if currentVal=="pass"
                 {
                     LessonViewCourseDetail(val0: Binding.constant(val0), currentValue:Binding.constant( viewModel.currentValue))
                     
                         .onTapGesture {
                                  
                             dataToTraverse.videoDetail = viewModel.currentValue.dataObj?.getVideos().videoDetails?[val0] ?? VideoDetail.init(id: 0, link: "", title: "", videoDetailDescription: "", type: "", quiz_result: "", videoID: 0, createdAt: "", updatedAt: "")
                          
                          viewModel.gotoLesson = true
                                  
                    }
                 }else
                 {
                     LessonViewCourseLocked(val0: Binding.constant(val0), currentValue:Binding.constant( viewModel.currentValue))
                 }
             }
             else
             {
                 LessonViewCourseDetail(val0: Binding.constant(val0), currentValue:Binding.constant( viewModel.currentValue))
                 
                     .onTapGesture {
                              
                         dataToTraverse.videoDetail = viewModel.currentValue.dataObj?.getVideos().videoDetails?[val0] ?? VideoDetail.init(id: 0, link: "", title: "", videoDetailDescription: "", type: "", quiz_result: "", videoID: 0, createdAt: "", updatedAt: "")
                      
                      viewModel.gotoLesson = true
                              
                }
             }
                
             
         }
     
            
         
        //End of lesson loop

     }
        NavigationLink("",destination:LessonScreen(isCourseScreenActive:$viewModel.gotoLesson),isActive:$viewModel.gotoLesson)
            .isDetailLink(false)
    }//end of lessons with if condition

}
.padding(.top,5)
.frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                            //End of lessons

                    }
                }
            }
            Spacer()
          }
        .onAppear(){
        //TODO: To be updated 
            viewModel.getVideoDetailDeatil(par:courseId)
           
        }
        .onTapGesture {
            
            UIApplication.shared.endEditing()
            
        }
        
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .navigationBarItems(leading: btnBack)
        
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


//struct CourseDetailScreen_Previews: PreviewProvider {
//    static var previews: some View {
//        CourseDetailScreen()
//    }
//}

