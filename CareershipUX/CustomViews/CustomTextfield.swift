//
//  CustomTextfield.swift
//  CareershipUX
//
//  Created by Apple on 02/08/2022.
//

import Foundation
import SwiftUI


struct CustomLabelView:View{
    
    var titleText:String
   // @Binding var descriptionText:String
  //  @FocusState private var textFieldIsFocused:Bool
   
    
    var body: some View {
        
        ZStack{
            
            Capsule()
                .foregroundColor(ThemeColor.background)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
                
        
                Capsule()
               .foregroundColor(false ? .white : Color("background_text"))
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height:  UIUXHeight.regular, alignment: .center)
                
                
               Text(titleText)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height:  UIUXHeight.regular, alignment: .leading)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                .background(false ? .white : .clear)
                .multilineTextAlignment(.leading)
                .offset(x:20)
                .padding(.horizontal, UIUXMargin.large_xxl)
             //   .focused($textFieldIsFocused)
                .onSubmit {
                }
        }
        .padding(.top,UIUXMargin.regular)
        
    }
}

struct CustomTextField: View{
    
    var titleText:String
    @Binding var descriptionText:String
    @FocusState private var textFieldIsFocused:Bool
   
    
    var body: some View {
        
        ZStack{
            
            Capsule()
                .foregroundColor(ThemeColor.background)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
                
        
                Capsule()
                .foregroundColor(textFieldIsFocused ? .white : Color("background_text"))
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height:  UIUXHeight.regular, alignment: .center)
                
                
                TextField(titleText, text: $descriptionText)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                .background(textFieldIsFocused ? .white : .clear)
                .padding(.horizontal, UIUXMargin.large_xxl)
                .focused($textFieldIsFocused)
                .onSubmit {
                }
        }
        .padding(.top,UIUXMargin.regular)
        
    }
}


struct CustomTextField_Previews: PreviewProvider {
    static var previews: some View {
        SignInScreen()
    }
}

//
//
//@State private var username: String = ""
//
//
//var body: some View {
//    TextField(
//        "User name (email address)",
//        text: $username
//    )
//    .focused($emailFieldIsFocused)
//    .onSubmit {
//        validate(name: username)
//    }
//    .textInputAutocapitalization(.never)
//    .disableAutocorrection(true)
//    .border(.secondary)
//
//    Text(username)
//        .foregroundColor(emailFieldIsFocused ? .red : .blue)
//}
