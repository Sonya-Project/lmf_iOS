//
//  AcrtivitieViewCourse.swift
//  CareershipUX
//
//  Created by Apple on 12/09/2022.
//

import SwiftUI
import SDWebImageSwiftUI
import Foundation

struct AcrtivitieViewCourse: View {
    
    
    //    @Binding var descriptionText:String
    //    @FocusState private var textFieldIsFocused:Bool

    var courseItem : CourseObj
    
    var courseProgress : CourseProgress
        
        var body: some View {
            
    VStack{
                
    ZStack{
                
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
                  
                   .frame(height: 100, alignment: .top)
                   .scaledToFit()
                  
                    // Fade Transition with duration
                  // .background(.black)
                   //.frame(width: 250, height: 90, alignment: .center)
                  // .cornerRadius(10)
                 //  .shadow(color: Color("color_shadow"),radius: 2)
            }
            .frame(height: 100, alignment: .top)
           Spacer()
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
                

                }
                .frame(width:280, height: 50,alignment: .leading)
                .offset(x:10)
                
              //  Spacer()
                
        ProgressView("Progress \(totalPercentage()) %", value:totalPercentageInt(), total: 100)
                    .frame(width:260, height: 20,alignment: .bottom)
                Spacer()
//                           .onReceive(timer) { _ in
//                               if downloadAmount < 100 {
//                                   downloadAmount += 2
//                               }
//                           }
              
                
            }
            .frame(width: 280, height: 200)
            .background(Color("background_text"))
            .cornerRadius(12)
            .shadow(color: Color("color_shadow"),radius: 5)
            //.padding(5)
        
            
        }
    
    func totalPercentage()->String{
        var valProg = (Double(courseProgress.totalPassVideo ?? 0) / Double(courseProgress.totalVideos ?? 0))*100
        
        
        valProg = Double(round(100 * valProg) / 100)
        if valProg>=100
        {
            valProg = 100
        }
        return valProg.description
    }
    
    func totalPercentageInt()->Double{
        var valProg = (Double(courseProgress.totalPassVideo ?? 0) / Double(courseProgress.totalVideos ?? 0))*100
        
        valProg = Double(round(100 * valProg) / 100)
        
        if valProg>=100
        {
            valProg = 100
        }
        
        return valProg
    }
    
    }

struct AcrtivitieViewCourse_Previews: PreviewProvider {
    static var previews: some View {
        AcrtivitieViewCourse(courseItem: CourseObj.init(customPlaylistID: 0, customPlaylistName: "", courseID: 0, courseName: "", courseImage: "", categoryID: 0, categoryName: "", categoryImage: "", interestTagID: 0, courseRating: "0"), courseProgress: CourseProgress.init(totalVideos: 0, totalWatchedVideo: 0, totalPassVideo: 0))
    }
}
