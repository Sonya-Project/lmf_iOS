//
//  CustomRectangleTextField.swift
//  CareershipUX
//
//  Created by Apple on 09/08/2022.
//






import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct CategoryItem: View{
    
    var titleText:String
    
    var categoryObject : Category
    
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
            
            
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(categoryObject.image ?? "")"))
               // Supports options and context, like `.delayPlaceholder` to show placeholder only when error
               .onSuccess { image, data, cacheType in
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
               .scaledToFit()
              // Fade Transition with duration
            
              
               .frame(width: UIUXHeight.medium-25, height:  UIUXHeight.medium-25, alignment: .center)
            
            
            
        }
        .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
        
            Text(categoryObject.name ?? "")
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
                .frame( height: 35)
               
            Spacer()
        }
      
        
    }
}


struct CategoryItem_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
