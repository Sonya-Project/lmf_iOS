//
//  SelectionOptionSelected.swift
//  CareershipUX
//
//  Created by Apple on 06/09/2022.
//

import Foundation
import SwiftUI

struct OptionSelected:View{
    
    @Binding var txt:String
    @Binding var isSelected:Bool
    
    var body: some View{
        if isSelected{
            ZStack{
                 Capsule()
                    .fill(.clear)
                    // .foregroundColor(ThemeColor.pink)
                     .padding(.vertical,10)
                    
                 HStack{
                     
                 Image("icon_mnt_selected")
                     .resizable()
                     .scaledToFill()
                     .frame(width: 12, height: 12, alignment: .leading)
                 
                 
                 
                 Text(txt)
                         .font(.custom(CustomFontInter.Light, size: CustomFontSize.small))
                     .multilineTextAlignment(.leading)
                     .lineLimit(2)
                  
                     //.minimumScaleFactor(0.5)
                     .foregroundColor(.black)
                     Spacer()
                 }
                 .frame(width: UIScreen.main.bounds.width*0.90, alignment: .center)
             }
             .frame(width: UIScreen.main.bounds.width*0.95, alignment: .trailing)
             .padding(.top,5)

        }else
        {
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
                     .lineLimit(2)
                  
                     //.minimumScaleFactor(0.5)
                     .foregroundColor(.black)
                     Spacer()
                 }
                 .frame(width: UIScreen.main.bounds.width*0.90, alignment: .center)
             }
             .frame(width: UIScreen.main.bounds.width*0.95, alignment: .trailing)
             .padding(.top,5)

        }
           }
}
