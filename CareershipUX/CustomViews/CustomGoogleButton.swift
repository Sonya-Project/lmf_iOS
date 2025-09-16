//
//  CustomGoogleButton.swift
//  CareershipUX
//
//  Created by Apple on 03/08/2022.
//


import Foundation

import Foundation
import SwiftUI

struct CustomGoogleButton: View {
    
    var buttonText:String
    
    var body: some View {
        
        ZStack{
            
            Capsule()
                .foregroundColor(Color("color_google"))
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            
            
            Capsule()
                .foregroundColor(Color("color_google"))
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            
            HStack{
                
                Image("icon_google")
                    .resizable()
                    .scaledToFill()
                    .frame(width: 25, height: 25)
                
                Text(buttonText)
                    .foregroundColor(.black)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.large))
                    .background(.clear)
                
            }
            .frame(alignment: .center)
            
        }
    }
}
