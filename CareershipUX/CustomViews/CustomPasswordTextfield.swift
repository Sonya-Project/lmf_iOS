//
//  CustomTextfield.swift
//  CareershipUX
//
//  Created by Apple on 02/08/2022.
//

import Foundation
import SwiftUI

struct CustomPasswordField: View{
    
    var titleText:String
    @Binding var descriptionText:String
    @FocusState private var textFieldIsFocused:Bool
    @Binding var isSecureField:Bool
    
    var body: some View {
        
        ZStack{
            
            Capsule()
                .foregroundColor(ThemeColor.background)
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
                
        
            Capsule()
                .foregroundColor(textFieldIsFocused ? .white : Color("background_text"))
                .frame(width:UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: UIUXHeight.regular, alignment: .center)
            HStack{
                
            if isSecureField{
                
                TextField(titleText, text: $descriptionText)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                    .background(textFieldIsFocused ? .white : .clear)
                    .padding(.horizontal,UIUXMargin.large_xxl)
                    .padding(.vertical,UIUXMargin.regular)
                        .focused($textFieldIsFocused)
                        .onSubmit {
                        }
            }else
            {
                
                SecureField(titleText, text: $descriptionText)
                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .background(textFieldIsFocused ? .white : .clear)
                            .padding(.horizontal,UIUXMargin.large_xxl)
                            .padding(.vertical,UIUXMargin.regular)
                            .focused($textFieldIsFocused)
                            .onSubmit {
                            }
                
              
            }
            
            Spacer()
            Button(action: {
                    isSecureField.toggle()
                        }) {
                Image(isSecureField ? "icon_show_password" : "icon_hide_password")
                                
                               
                        }
                        .frame(width: 45, height: 45, alignment: .trailing)
                        .padding(.trailing,40)
            }
            
        }
  
        
    }
}


struct CustomPasswordField_Previews: PreviewProvider {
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
