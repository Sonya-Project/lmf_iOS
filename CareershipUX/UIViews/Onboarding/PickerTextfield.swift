//
//  PickerTextfield.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 12/09/2023.
//

import SwiftUI

struct PickerTextfield: View {
    
    let title: String
    let placeholder: String
    let pickerData: [String]
    
    @Binding var text: String
    @State private var index: Int = 0
    
    
    
    var body: some View {
        VStack(alignment: .leading,spacing: 10) {
            HStack {
                Text(title)
                    .font(.custom(CustomFontInter.Bold, size: 16))
                Text("*")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .foregroundColor(ThemeColor.pink)
                Spacer()
            }
            
            PickerTextFieldRepresentable(placeholder: placeholder, pickerData: pickerData, text: $text, selectedPickerIndex: $index)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .padding(.horizontal,24)
                .background(Capsule().stroke(Color(UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26)),lineWidth: 1))
                .background(Capsule().fill(Color(UIColor(red: 1, green: 1, blue: 1, alpha: 0.6))))
                .overlay(alignment: .trailing) {
                    Image("ArrowDown")
                        .padding(.trailing,24)
                        
                }
        }
    }
}

struct PickerTextfield_Previews: PreviewProvider {
    static var previews: some View {
        PickerTextfield(title: "What is your ethnicity? *", placeholder: "Choose ethnicity", pickerData: [], text: .constant(""))
    }
}
