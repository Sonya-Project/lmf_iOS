//
//  PrimaryButton.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import SwiftUI

struct PrimaryButton: ButtonStyle {
    
    @State var color = ThemeColor.pink
    @State var height: CGFloat = 60
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.custom(CustomFontInter.Bold, size: 15))
            .foregroundColor(Color.white)
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(
                Capsule()
                    .fill(color)
            )
    }
}


struct SecondryButton: ButtonStyle {
    
    @State var color = ThemeColor.blue
    @State var height: CGFloat = 60
    
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.custom(CustomFontInter.Bold, size: 15))
            .foregroundColor(color)
            .frame(maxWidth: .infinity)
            .frame(height: height)
            .background(Capsule().fill(Color.white))
            .background(Capsule().stroke(lineWidth: 2).foregroundColor(color))
    }
}
