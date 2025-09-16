//
//  CustomTextFieldView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI

struct CustomTextFieldView: View {
    @State var placeholder: String
    @Binding var text: String
    @FocusState private var focus: Bool
    @State var keyboardType: UIKeyboardType = .default
    var body: some View {
        TextField(placeholder, text: $text)
            .frame(maxWidth: .infinity)
            .frame(height: 60)
            .font(.custom(CustomFontInter.Medium, size: 17))
            .padding(.horizontal,28)
            .focused($focus)
            .autocorrectionDisabled()
            .textInputAutocapitalization(.never)
            .keyboardType(keyboardType)
            .background(
                Capsule()
                    .fill(focus ? Color.white : Color.white.opacity(0.6))
            )
    }
}

struct CustomTextFieldView_Previews: PreviewProvider {
    static var previews: some View {
        CustomTextFieldView(placeholder: "Enter your email", text: .constant(""))
    }
}
