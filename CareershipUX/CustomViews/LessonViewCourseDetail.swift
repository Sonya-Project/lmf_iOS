//
//  LessonViewCourseDetail.swift
//  CareershipUX
//
//  Created by Apple on 02/09/2022.
//

import SwiftUI

struct LessonViewCourseDetail: View {
    
    @Binding var val0 : Int
    @Binding var currentValue:courseDetailData
    var body: some View {
        HStack{

        ZStack{

            ZStack{
              Text("0\(val0+1)")
                    .foregroundColor(Color("color_text_gray"))
                    .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                    .padding(15)
                  
            }
            .background(.white)
            .foregroundColor(.white)
            .clipShape(Circle())
        .frame(width:  70,height:70 , alignment: .center)

        }
        .frame(width:  70,height:70 , alignment: .center)
        .shadow(color: Color("color_shadow"),radius: 5)

            
        VStack{

        HStack{
            Text("\(currentValue.dataObj?.getVideos().videoDetails?[val0].title ?? "")")
        .foregroundColor(.black)
        .lineLimit(2)
        .multilineTextAlignment(.leading)
        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
        .frame(alignment: .leading)
        Spacer()
        }


        HStack{
            HStack{
                Image("icon_video")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 15, height: 15, alignment: .center)
                
                Text("1 video")
                .foregroundColor(Color("color_text_gray"))
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
                .frame( alignment: .leading)
                
            }
            .padding(.trailing,4)
            
            
            HStack{
                Image("icon_quiz")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 15, height: 15, alignment: .center)
                Text("3 Quiz")
                .foregroundColor(Color("color_text_gray"))
                .lineLimit(1)
                .multilineTextAlignment(.leading)
                .font(.custom(CustomFontInter.Light, size: CustomFontSize.xx_small))
                .frame( alignment: .leading)
                
            }
        Spacer()
               
        }

        .frame(alignment: .leading)
        .padding(.bottom,1)
          
            //end of video and and quiz detail part

           
            

        }

        .frame(height:80,alignment: .leading)

            
          //start quiz button
            ZStack {

            Circle()
            .cornerRadius(12)
            .foregroundColor(ThemeColor.pink)
            .frame(width: 32, height: 32, alignment: .center)

            Image("icon_play")
            .resizable()
            .scaledToFit()
            .padding(.vertical,12)
            .frame(width: 36, height: 36, alignment: .center)

            }
            .frame(alignment: .leading)
            .shadow(color: Color("color_shadow"),radius: 5)

            
            
            
        }
        .background(Color("background_text"))
        .cornerRadius(10)
        .shadow(color: Color("color_shadow"),radius: 5)
        .frame(width:UIScreen.main.bounds.width-20, height:80,alignment: .leading)
                
      
    }
}

struct LessonViewCourseDetail_Previews: PreviewProvider {
    static var previews: some View {
        CourseDetailScreen()
    }
}
