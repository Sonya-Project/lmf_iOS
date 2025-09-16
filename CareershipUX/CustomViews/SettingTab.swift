//
//  SettingTab.swift
//  CareershipUX
//
//  Created by Apple on 09/09/2022.
//

import Foundation
import SwiftUI

struct SettingTab:View{
    
    var title:String
    var colorSelected:String
    var imgName:String
    
    var body: some View{
        
        ZStack{
        
           Rectangle()
                .cornerRadius(10)
                .foregroundColor(Color("color_setting_tab"))
                .padding(.top,18)
            
            Text(title)
                    .padding(.leading,5)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.x_small))
                .frame(width: UIScreen.main.bounds.width*0.38, height: 50, alignment: .bottom)
            
            ZStack{
      
                Circle()
                    .fill(Color(colorSelected))
                    .frame(width: 35, height: 35, alignment: .center)
                    
            Image(imgName)
                .resizable()
                .scaledToFill()
               
                .background(Color(colorSelected))
                .frame(width: 10, height: 10, alignment: .center)
                .zIndex(2)
            }
            .frame(width: UIScreen.main.bounds.width*0.38, height: 60, alignment: .trailing)
            .padding(.trailing,5)
            .offset(y:-10)
            .shadow(radius: 5)
            
            ZStack{
      
                Circle()
                    .fill(Color(colorSelected))
                    .frame(width: 35, height: 35, alignment: .center)
                    
            Image(imgName)
                .resizable()
                .scaledToFill()
               
                .background(Color(colorSelected))
                .frame(width: 10, height: 10, alignment: .center)
                .zIndex(2)
            }
            .frame(width: UIScreen.main.bounds.width*0.38, height: 60, alignment: .trailing)
            .padding(.trailing,5)
            .offset(y:-10)
            
        }
        .frame(width: UIScreen.main.bounds.width*0.4, height: 60, alignment: .center)
    
        
        
    }
    
}
