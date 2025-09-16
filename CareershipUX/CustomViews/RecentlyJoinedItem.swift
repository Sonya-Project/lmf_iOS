//
//  RecentlyJoinedItem.swift
//  CareershipUX
//
//  Created by Apple on 11/08/2022.
//


import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct RecentlyJoinedItem: View{
    
    var recentItem:RecentlyJoinedUser
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
        VStack{
            
            ZStack{
            
        ZStack{
            Circle()
                .cornerRadius(18)
                //.shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(ThemeColor.background)
            
            Circle()
                .cornerRadius(18)
               // .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(Color("background_text"))
                
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(recentItem.image ?? "")"))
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
           //        Rectangle()
                   Circle()
                       .fill(AngularGradient(gradient: Gradient(colors: [.randomC(),.gray]), center: .center))
                        .blur(radius: 5)
                        .shadow(color: .black, radius: 6)
                        .blur(radius: 8, opaque: false)
                       // .mask(self.blur(radius: 20))
                       // .overlay(blur(radius: 5))
//
                   
               }
               .indicator(.activity) // Activity Indicator
               .transition(.fade(duration: 0.5))
               .scaledToFill()
                .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
                .clipShape(Circle())
            
        }
                
        .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
          }
            .frame(width: UIUXHeight.medium+6, height: UIUXHeight.medium+6)
            .background(.white)
            .clipShape(Circle())
            .shadow(color: Color("color_shadow"),radius: 5)
            
            Text(recentItem.fullName ?? "")
                .foregroundColor(.black)
                .lineLimit(2)
                
                .multilineTextAlignment(.center)
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
                .frame(width: 60,height:45)
               
            Spacer()
        }
      
        
    }
}


struct RecentlyListItem: View{
    
    var recentItem:userDetail
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
        VStack{
            
            ZStack{
            
        ZStack{
            Circle()
                .cornerRadius(18)
                //.shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(ThemeColor.background)
            
            Circle()
                .cornerRadius(18)
               // .shadow(color: Color("color_shadow"),radius: 5)
                .foregroundColor(Color("background_text"))
                
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(recentItem.image ?? "")"))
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
                   Circle()
                       .fill(AngularGradient(gradient: Gradient(colors: [.randomC(),.gray]), center: .center))
                        .blur(radius: 5)
                        .shadow(color: .black, radius: 6)
                        .blur(radius: 8, opaque: false)
               }
               .indicator(.activity) // Activity Indicator
               .transition(.fade(duration: 0.5))
               .scaledToFill()
                .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
                .clipShape(Circle())
            
        }
                
        .frame(width: UIUXHeight.medium, height: UIUXHeight.medium)
          }
            .frame(width: UIUXHeight.medium+6, height: UIUXHeight.medium+6)
            .background(.white)
            .clipShape(Circle())
            .shadow(color: Color("color_shadow"),radius: 5)
            
            Text(recentItem.full_name ?? "")
                .foregroundColor(.black)
                .lineLimit(2)
                
                .multilineTextAlignment(.center)
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
                .frame(width: 60,height:45)
               
            Spacer()
        }
      
        
    }
}



struct RecentlyJoinedItem_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
