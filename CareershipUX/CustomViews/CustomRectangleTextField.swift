//
//  CustomRectangleTextField.swift
//  CareershipUX
//
//  Created by Apple on 09/08/2022.
//

import Foundation
import SwiftUI

struct CustomRectangleTextField: View{
    
    var titleText:String
    @Binding var descriptionText:String
    @FocusState private var textFieldIsFocused:Bool
   
    
    var body: some View {
        
        ZStack{
            
            Rectangle()
                .foregroundColor(ThemeColor.background)
                .frame( height: UIUXHeight.regular, alignment: .center)
                .cornerRadius(8)
                .shadow(color: Color("color_shadow"), radius: 5)
                
            
                Rectangle()
                .foregroundColor(textFieldIsFocused ? .white : Color("background_text"))
                .frame( height:  UIUXHeight.regular, alignment: .center)
                .cornerRadius(8)
                
                
                TextField(titleText, text: $descriptionText)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                .background(textFieldIsFocused ? .white : .clear)
                .padding(.horizontal, UIUXMargin.regular)
                .focused($textFieldIsFocused)
                .onSubmit {
                }
        }
      
        
    }
}


struct CustomRectangleTextField_Previews: PreviewProvider {
    static var previews: some View {
        HomeScreen()
    }
}
