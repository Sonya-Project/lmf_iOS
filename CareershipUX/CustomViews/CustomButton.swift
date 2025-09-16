//
//  CustomButton.swift
//  CareershipUX
//
//  Created by Apple on 02/08/2022.
//

import Foundation

import Foundation
import SwiftUI

struct CustomButtonPink: View {
    
        var buttonText:String
    
        var body: some View {
            
        ZStack {
            
            Capsule()
                .foregroundColor(ThemeColor.pink)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            
            
            Capsule()
                .foregroundColor(ThemeColor.pink)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            
            
            Text(buttonText)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
                .foregroundColor(.white)
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.large))
                .background(.clear)
        }
    }
}
