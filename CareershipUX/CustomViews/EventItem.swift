//
//  CourseItem.swift
//  CareershipUX
//
//  Created by Apple on 10/08/2022.
//


import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct EventItem: View{
    
    
    var eventData : UpcomingEvent
    
    let data = Array(1...8).map{"Item \($0)"}
    
    let layout = [
        GridItem(.flexible(minimum: 5, maximum: 5))

    ]
    
    
    var titleText:String
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
        HStack{
            
        ZStack{

            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(eventData.image ?? "")"))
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
               .frame(width:  120,height:100 , alignment: .center)
                .cornerRadius(10)
                .background(.black)
                
                .cornerRadius(10)
        }
        .frame(width:  120,height:120 , alignment: .leading)
        .padding(.leading,10)
        .shadow(color: Color("color_shadow"),radius: 5)
       
            VStack{
            
                HStack{
                    Text(eventData.name ?? "")
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    .frame( alignment: .leading)
                Spacer()
                }
                 
                
                HStack{
                    Text(eventData.tagCategory ?? "")
                    .foregroundColor(Color("color_text_gray"))
                    .lineLimit(1)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Light, size: CustomFontSize.x_small))
                    Spacer()
                    }
                .padding(.bottom,1)
                
                    HStack{
                        
                    Text(convertDateToDate(valIn:eventData.endDate ?? ""))
                    .foregroundColor(Color("color_text_gray"))
                    .lineLimit(1)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
                   
                        Spacer()
                        
                        HStack{
                            
                            
                            
                        }
                        
                        }
                   
                
        HStack{
            
            Text(convertDateToTime(valIn:eventData.endDate ?? ""))
                .foregroundColor(Color("color_text_gray"))
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
               
                    Spacer()
    ZStack{
             
        if eventData.eventRsvpUsers?.count ?? 0 > 1
        {
           
        
            ForEach((1...4).reversed(), id: \.self) {
                        
            let vurrentval:Int = $0
            
            Text("\($0)…")
                .hidden()
           
               
            WebImage(url: URL(string: "\(Endpoint.BaseUrlImage.rawValue)\(returnParam(vt:$0,eventD:eventData))"))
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
                        .blur(radius: 8, opaque: true)
               }
               .indicator(.activity) // Activity Indicator
               .transition(.fade(duration: 0.5))
           
                .scaledToFill()
                .clipShape(Circle())
                .frame(width: 22, height: 22, alignment: .center)
                .shadow(color: Color("color_shadow"),radius: 5)
                .zIndex(-1)
                .offset(x:CGFloat(-1 + (-6 * $0)))
                
                
                if ($0==4)
                {
                    ZStack{
                        Text("\(eventData.eventRsvpUsers?.count ?? 0)+")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.white)
                            .font(.custom(CustomFontInter.Regular, size:6))
                    }
                    .frame(width: 18, height: 18, alignment: .center)
                    .background(ThemeColor.pink)
                    .shadow(color: Color("color_shadow"),radius: 5)
                    .frame( alignment: .center)
                    .clipShape(Circle())
                    .zIndex(1)
                }
                
                        }
    }

                    }
                    
                    
                  
                }
                    
                
                
        Spacer()
            
            }
            .frame( height:80,alignment: .leading)
        }
        .background(Color("background_text"))
        .cornerRadius(10)
        .shadow(color: Color("color_shadow"),radius: 5)
        .padding(10)
       
        
    }
    
    func returnParam(vt:Int,eventD:UpcomingEvent)->String{
       
        return eventD.eventRsvpUsers?[vt].user?.image ?? ""
    }
    
    func convertDateToDate(valIn:String)->String{
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

        let myString = valIn // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "dd-MMM-yyyy"
        // again convert your date to string
        let myStringDate = formatter.string(from: yourDate ?? Date())

        return myStringDate
    }
    
    func convertDateToTime(valIn:String)->String{
        
        let formatter = DateFormatter()
        // initially set the format based on your datepicker date / server String
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSS'Z'"

        let myString = valIn // string purpose I add here
        // convert your string to date
        let yourDate = formatter.date(from: myString)
        //then again set the date format whhich type of output you need
        formatter.dateFormat = "HH:mm a"
        // again convert your date to string
        let myStringDate = formatter.string(from: yourDate ?? Date())

        return myStringDate
    }
    
}


struct EventItem_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
