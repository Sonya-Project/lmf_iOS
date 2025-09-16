//
//  SelectionVIew.swift
//  CareershipUX
//
//  Created by Apple on 30/08/2022.
//

import Foundation
import SwiftUI


struct SelectionView: View{
    
   
    @Binding var currentTitle:String
    @Binding var isSelected:Bool
    
   
    var body: some View {

       
            
            if isSelected{
               ZStack {
                    Capsule()
//                        .fill(Color("color_selected"))
                        .foregroundColor(ThemeColor.pink)
                        .padding(.vertical,10)
                       
                    HStack{
                    Image("icon_radio_on")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 12, height: 12, alignment: .leading)
                    
                    
                    
                    Text(currentTitle)
                            .font(.custom(CustomFontInter.Light, size: CustomFontSize.medium))
                        .multilineTextAlignment(.leading)
                        .lineLimit(2)
                        .minimumScaleFactor(0.5)
                        .foregroundColor(.white)
                        Spacer()
                    }
                    .frame(width: UIScreen.main.bounds.width*0.85, height: 70, alignment: .center)
                }
                .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
               

            }
            else{
                ZStack {
                     Capsule()
//                         .fill(Color("color_unselected"))
                         .foregroundColor(ThemeColor.pink)
                         .padding(.vertical,10)
                        
                     HStack{
                     Image("icon_radio_off")
                         .resizable()
                         .scaledToFill()
                         .frame(width: 12, height: 12, alignment: .leading)
                     
                     
                     
                     Text(currentTitle)
                             .font(.custom(CustomFontInter.Light, size: CustomFontSize.medium))
                         .multilineTextAlignment(.leading)
                         .lineLimit(2)
                      
                         .minimumScaleFactor(0.5)
                         .foregroundColor(.black)
                         Spacer()
                     }
                     .frame(width: UIScreen.main.bounds.width*0.85, height: 70, alignment: .center)
                 }
                 .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                 
            }
            

    }
}



struct SelectionView_Previews: PreviewProvider {
    static var previews: some View {
        QuizQuestionsScreen( isCOurseACTIVE: Binding.constant(false))
    }
}

