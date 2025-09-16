//
//  OptionUnselected.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import Foundation
import SwiftUI

struct OptionUnSelected:View{
    
    @Binding var txt:String
    
    var body: some View{
        
        ZStack{
             Capsule()
                .fill(.clear)
                // .foregroundColor(ThemeColor.pink)
                 .padding(.vertical,10)
                
             HStack{
                 
             Image("icon_radio_off")
                 .resizable()
                 .scaledToFill()
                 .frame(width: 12, height: 12, alignment: .leading)
             
             
             
             Text(txt)
                     .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                 .multilineTextAlignment(.leading)
              
              
                // .minimumScaleFactor(0.5)
                 .foregroundColor(.black)
                 Spacer()
             }
             .frame(width: UIScreen.main.bounds.width*0.90, alignment: .center)
         }
         .frame(width: UIScreen.main.bounds.width*0.95, alignment: .trailing)
         .padding(.top,5)
    }
}
