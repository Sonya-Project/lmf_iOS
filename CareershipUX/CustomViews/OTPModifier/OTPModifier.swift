//
//  OTPModifier.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/09/2023.
//

import SwiftUI
import Combine

struct OTPModifier: ViewModifier {
    @Binding var pin: String
    
    var textLimt = 1
    
    func limitText(_ upper : Int) {
        if pin.count > upper {
            self.pin = String(pin.prefix(upper))
        }
    }
    
    func body(content: Content) -> some View {
        content
            .font(.custom(CustomFontInter.SemiBold, size: 22))
            .onReceive(Just(pin)) {_ in limitText(textLimt)}
            .multilineTextAlignment(.center)
            .keyboardType(.numberPad)
            .frame(height: 60)
            .frame(maxWidth: 70)
            .background(RoundedRectangle(cornerRadius: 10).fill(Color.white))
    }
}
