//
//  MenteeTab.swift
//  CareershipUX
//
//  Created by Apple on 08/09/2022.
//

import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct MenteeTab:View {
    
    var titleText:String
    
    var categoryObject : Category
    
    var currentValue : MenteeRequest
  
    @State var goToDetail = false
    
    
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
        VStack{
        ZStack{
            Rectangle()
                .cornerRadius(18)
                .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(ThemeColor.background)
            
         
            Rectangle()
                .cornerRadius(18)
                .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(Color("background_text"))
            
            
//            Image("icon_category")
//                .resizable()
//                .scaledToFill()
//                .padding()
        
            
//            AsyncImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(categoryObject.image ?? "")")){
//                     phase in
//                     if let image = phase.image {
//                         image
//                             .imageModifier()
//                             .padding()
//                     } else if phase.error != nil {
//                         Image(systemName: "ant.circle.fill").placeholderModifier()
//                             .padding()
//                     }else
//                     {
//                         Image(systemName: "photo.circle.fill").placeholderModifier()
//                             .padding()
//                     }
//                 }
//
            
            VStack{
                WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(currentValue.menteeRequestForm?.support ?? "")"))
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
               }
               .indicator(.activity) // Activity Indicator
               .transition(.fade(duration: 0.5))
               .scaledToFit()
               .clipShape(Circle())
              // Fade Transition with duration
               .padding(.top,5)
               .shadow(color: Color("color_shadow"),radius: 5)
               .frame(width:(UIScreen.main.bounds.width-200)/2, height: ((UIScreen.main.bounds.width-200)/2))
            
                
                Text(currentValue.menteeRequestForm?.fullName ?? "")
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                    
                HStack{
                    Text(currentValue.menteeRequestForm?.industry ?? "")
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
                        .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))
//
//                    Text("Developemnt")
//                            .foregroundColor(Color("color_text_gray"))
//                            .minimumScaleFactor(0.5)
//                            .lineLimit(1)
//                            .padding(.horizontal,5)
//                            .background(
//                                        RoundedRectangle(cornerRadius: 8)
//                                            .stroke(Color("color_mentor_skill"), lineWidth: 2)
//
//                                    )
//                            .background(Color("color_mentor_skill"))
//                            .multilineTextAlignment(.leading)
//                            .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))
                }
                .frame(width: 130)
               
                
                
                Text(currentValue.menteeRequestForm?.currentlyWorking ?? "")
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .multilineTextAlignment(.center)
                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
                    .offset(y:2)
                   
                Text(currentValue.menteeRequestForm?.support ?? "")
                    .foregroundColor(Color("color_blue"))
                    .lineLimit(1)
                    .multilineTextAlignment(.center)
                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
                    .offset(y:2)
                
                    
            Spacer()
            }
            
        }
        .frame(width:(UIScreen.main.bounds.width-100)/2, height: ((UIScreen.main.bounds.width-20)/2))
        
           
            Spacer()
        }
     
        
    }
}


struct MenteeTab_Previews: PreviewProvider {
    static var previews: some View {
        ConnectHome()
    }
}
