//
//  MentorCOurseItem.swift
//  CareershipUX
//
//  Created by Apple on 07/09/2022.
//

import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct MentorCOurseItem: View{
    

//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool

    var courseItem : CourseVideoMentor
    
    var body: some View {
        
        VStack{
            
        ZStack{
            
            
//            Rectangle()
//
//                .cornerRadius(8)
//                .shadow(color: Color("color_shadow"),radius: 5)
//                .foregroundColor(ThemeColor.background)
//
//
//            Rectangle()
//                .cornerRadius(8)
//                .shadow(color: Color("color_shadow"),radius: 5)
//                .foregroundColor(Color("background_text"))

            
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(courseItem.course?.image ?? "")"))
               // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
               .onSuccess {
                   image, data, cacheType in
                   // Success
                   // Note: Data exist only when queried from disk cache or network. Use `.queryMemoryData` if you really need data
               }
               .resizable()
                // Resizable like SwiftUI.Image, you must use this modifier or the view will use the image bitmap size
               .placeholder(Image(systemName: "photo")) // Placeholder Image
                // Supports ViewBuilder as well
               .placeholder {
                   Rectangle().foregroundColor(.gray)
               }
               .indicator(.activity) // Activity Indicator
               .transition(.fade(duration: 0.5))
               .scaledToFill()
                // Fade Transition with duration
              // .background(.black)
               .frame(width: 150, height: 90, alignment: .center)
               .cornerRadius(10)
               .shadow(color: Color("color_shadow"),radius: 2)
        }
        .frame(width: 160, height: 100, alignment: .center)
       
       
        
        
       
            VStack(alignment:.leading){

//                Text(courseItem.course?.categories?[0].name ?? "")
//                        .foregroundColor(Color("color_text_gray"))
//                        .lineLimit(1)
//                        .multilineTextAlignment(.leading)
//                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))

                Text(courseItem.course?.name ?? "")
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                    

                HStack{
                    Image("icon_rating_selected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)

                    Image("icon_rating_selected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)

                    Image("icon_rating_selected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)

                    Image("icon_rating_selected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)

                    Image("icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)

                    Spacer()

                }

        Spacer()

            }
            .frame(width: 160, height: 60)
            .padding(.leading,5)
           
        
            
        }
       
        .background(Color("background_text"))
        .cornerRadius(12)
        .shadow(color: Color("color_shadow"),radius: 5)
        //.padding(5)
    
        
    }
}

