//
//  CustomTextfieldWIthImage.swift
//  CareershipUX
//
//  Created by Apple on 05/09/2022.
//

import Foundation
import SwiftUI
struct CustomTextFIeldWithImage:View{
    
    var titleText:String
    @Binding var descriptionText:String
    @FocusState private var textFieldIsFocused:Bool
    @Binding var locationS:String
    var didFinis:()->Void
    var body: some View {
        
        ZStack{
            
            Capsule()
                .foregroundColor(ThemeColor.background)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
                
        
                Capsule()
                .foregroundColor(textFieldIsFocused ? .white : ThemeColor.background)
                .overlay(
                            RoundedRectangle(cornerRadius: UIUXHeight.regular)
                                .stroke(Color.black, lineWidth: 2)
                        )
             
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            HStack{
    
                TextField(titleText,text: $descriptionText)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    .background(textFieldIsFocused ? .white : .clear)
                    .padding(.horizontal,UIUXMargin.large_xxl)
                    .padding(.vertical,UIUXMargin.regular)
                        .focused($textFieldIsFocused)
                        .onSubmit {
                            
                        }
                    
                        .onChange(of: descriptionText) { newValue in
                           locationS="\(newValue)"
                            didFinis()
                        }
                        
           
            
            Spacer()
            Button(action: {
                  
                        }) {
                            
                                Image( "icon_filter" )
                                
                        }
                        .frame(width: 45, height: 45, alignment: .trailing)
                        .padding(.trailing,40)
            }
            
        }
       
  
        
    }
}
struct CustomTextFIeldWithImage_Previews: PreviewProvider {
    static var previews: some View {
        ConnectHome()
    }
}
