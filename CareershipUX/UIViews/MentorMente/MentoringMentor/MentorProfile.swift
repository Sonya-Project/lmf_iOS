//
//  MentorProfile.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI

struct MentorProfile: View {
    @Environment(\.openURL) var openURL
    let layoutCourse = [
        GridItem(.adaptive(minimum: 160 ,maximum: 160))
    ]
    var currentValue:Datum
    @Binding var justSHowBottom : Bool
   // var btnBack = CustomBackButton()
   
   @StateObject var viewModel = mentorViewModel()
   
   @Binding var currentBackStatus : Bool
    
    
   var body: some View {
       
       VStack{
          
           NavBarTitleView.init(currentTitle:Binding.constant("Mentor Profile"))
           
           
           
           ScrollView{
               
               Group{
               ZStack{
                   
                   WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\( dataToTraverse.datumVal.image ?? "")"))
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
                  }// Activity Indicator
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
                       openURL(URL(string: dataToTraverse.datumVal.linkedURL ?? "")!)
                   }
                   }
                   .frame(width:UIScreen.main.bounds.width-40, height: ((UIScreen.main.bounds.width-100)/2),alignment: .topTrailing)
               }
               .frame(width:UIScreen.main.bounds.width-40, height: ((UIScreen.main.bounds.width-100)/2))
               
                   Text(dataToTraverse.datumVal.fullName ?? "")
                   .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.large))
                   .multilineTextAlignment(.center)
                   .lineLimit(2)
                   .foregroundColor(.black)
                   .frame(width:UIScreen.main.bounds.width-80)
               
               //industry missing
//           HStack{
//               Text(dataToTraverse.datumVal.industry ?? "")
//                   .foregroundColor(Color("color_text_gray"))
//                   .lineLimit(1)
//                   .padding(.horizontal,5)
//                   .minimumScaleFactor(0.5)
//                   .background(
//                               RoundedRectangle(cornerRadius: 8)
//                                   .stroke(Color("color_mentor_skill"), lineWidth: 2)
//
//                           )
//                   .background(Color("color_mentor_skill"))
//                   .multilineTextAlignment(.leading)
//                   .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
//
//           }
//           .frame(width:UIScreen.main.bounds.width-80)
               
             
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

            Text(dataToTraverse.datumVal.university ?? "")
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

                Text(dataToTraverse.datumVal.instructor ?? "")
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

                   Text("Last Date: \(dataToTraverse.datumVal.lastDate ?? "")")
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

                   Text(dataToTraverse.datumVal.duration ?? "")
                   .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                   .frame(alignment: .leading)
                   

                      }
                      .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                      .offset(x:15)
               }
               //end of personal info
               Group{
                   
                   Text("About \(dataToTraverse.datumVal.fullName ?? "")")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                       .padding(.top,5)
                   
                   LongText(dataToTraverse.datumVal.bio ?? "",4)
                       .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                   //.lineLimit(5)
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                   
                   Text("Courses")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                       .padding(.top,5)
                   ScrollView(.horizontal){
                       
           LazyHGrid.init(rows: layoutCourse, spacing: 10){
               
               ForEach(dataToTraverse.datumVal.videos ?? [CourseVideoMentor](),id:\.self){
                   item in
                   
                   let valItem = item as CourseVideoMentor
                   
                   MentorCOurseItem.init(courseItem: valItem)
                  
                   
               }
               
           }
                       .frame(height: 190)
                       .padding(.leading,10)
                       // .background(.white)
                       
                       
                   }
                   
                   
                   
                   Text("Mentoring Guide")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                       .padding(.top,5)
                   
                   LongText(dataToTraverse.datumVal.mentoringGuide ?? "",4)
                       .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                   //.lineLimit(5)
                       .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                   
                   
                   
               Text("Terms and Condition")
                   .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                   .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
                   .padding(.top,5)
               
               LongText(dataToTraverse.datumVal.termsCondition ?? "",4)
                   .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
               //.lineLimit(5)
                   .frame(width: UIScreen.main.bounds.width-20, alignment: .leading)
               }
           }
           
           if !justSHowBottom
           {
               
           
           
           ZStack{
               
               Capsule()
                   .fill(Color("color_blue"))
                   //.foregroundColor(ThemeColor.pink)
                   .padding(.vertical,10)
                   .padding(.trailing,10)
               if viewModel.hasData
               {
                   Text("Request Sent")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .foregroundColor(.white)
                      
               }
               else
               {
                   Text("Connect")
                       .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                       .foregroundColor(.white)
                       .onTapGesture {
                          
                        viewModel.postQuizResult(par: (dataToTraverse.datumVal.id ?? 0).description)
                          
                       }
               }
              
               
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
//
//struct MentorProfile_Previews: PreviewProvider {
//    static var previews: some View {
//       // MentorProfile(currentValue: Datum.init(id: 0, fullName: "", email: "", ethnicity: "", identify: "", currentlyDo: "", country: "", linkedURL: "", industry: "", support: "", currentlyWork: "", programme: "", university: "", instructor: "", lastDate: "", duration: "", bio: "", mentoringGuide: "", termsCondition: "", image: "", status: "", userID: 0, createdAt: "", updatedAt: "", videos: nil), currentBackStatus: Binding.constant(false))
//    }
//}
