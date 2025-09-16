//
//  SecureTextField.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI

struct SecureTextField: View {
    
    @State var placeholder: String
    @Binding var text: String
    @State var isHidden: Bool = true
    @FocusState private var focus: Bool
    
    var body: some View {
        HStack {
            if isHidden {
                SecureField(placeholder, text: $text)
                    .focused($focus)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .font(.custom(CustomFontInter.Medium, size: 17))
            } else {
                TextField(placeholder, text: $text)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                    .focused($focus)
                    .frame(maxWidth: .infinity)
                    .frame(height: 60)
                    .font(.custom(CustomFontInter.Medium, size: 17))
            }
            Button {
                isHidden.toggle()
            } label: {
                Image(isHidden ? "icon_hide_password" : "icon_show_password")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(3)
                    .frame(width: 24,height: 24)
                    
            }

        }
        .padding(.horizontal,28)
        .background(
            Capsule()
                .fill(focus ? Color.white : Color.white.opacity(0.6))
        )
    }
}

struct SecureTextField_Previews: PreviewProvider {
    static var previews: some View {
        SecureTextField(placeholder: "Enter your password", text: .constant(""))
    }
}
