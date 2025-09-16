//
//  CourseItem.swift
//  CareershipUX
//
//  Created by Apple on 10/08/2022.
//


import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct CourseItem: View{
    

//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool

    var courseItem : CourseObj
    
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

            
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(courseItem.courseImage ?? "")"))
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

                Text(courseItem.categoryName ?? "")
                        .foregroundColor(Color("color_text_gray"))
                        .lineLimit(1)
                        .multilineTextAlignment(.leading)
                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))

                Text(courseItem.courseName ?? "")
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                   
                
                HStack{
                    Image(Int(courseItem.courseRating ?? "0") ?? 0>0 ? "icon_rating_selected":"icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)
                       
                    
                    
                    Image(Int(courseItem.courseRating ?? "0") ?? 0>1 ? "icon_rating_selected":"icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)
                        

                    Image(Int(courseItem.courseRating ?? "0") ?? 0>2 ? "icon_rating_selected":"icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)
                        

                    Image(Int(courseItem.courseRating ?? "0") ?? 0>3 ? "icon_rating_selected":"icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)
                       

                    Image(Int(courseItem.courseRating ?? "0") ?? 0>4 ? "icon_rating_selected":"icon_rating_unselected")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 14 , height: 14, alignment: .leading)
                        
                    Spacer()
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


struct CourseItem_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
