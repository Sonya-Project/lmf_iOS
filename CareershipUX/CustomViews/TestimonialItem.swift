//
//  CourseItem.swift
//  CareershipUX
//
//  Created by Apple on 10/08/2022.
//


import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct TestimonialItem: View{
    
    let data = Array(1...8).map{"Item \($0)"}
    
    let layout = [
        GridItem(.flexible(minimum: 5, maximum: 5))

    ]
    
    
    var titleObj:TestimonialElement
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
    
    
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
            
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(titleObj.user.image ?? "")"))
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
            .padding(.top,10)
            
            
            Spacer()
            
            HStack{
                
                Image("Frame-1")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 20, height: 20, alignment: .top)
                    .offset(y:-15)
                    .padding()
                
                Text(titleObj.testimonialDescription ?? "")
                    .foregroundColor(Color("color_text_gray"))
                    .lineLimit(5)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.xxx_small))
                    .frame(width: UIScreen.main.bounds.width-UIUXHeight.large_xxll-60)
                    
                Image("Frame")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 20, height: 20, alignment: .bottom)
                    .offset(y: 15)
                    .padding()
                
                
                
            }
            .frame( height: 50, alignment: .center)
            .padding(.bottom)
           
       
        }
        .frame(width: UIScreen.main.bounds.width-UIUXMargin.regular, height: 160, alignment: .center)
        .background(Color("background_text"))
        .cornerRadius(10)
        .shadow(color: Color("color_shadow"),radius: 5)
        .padding(10)
       
        
    }
}


struct TestimonialItem_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
