//
//  PasswordChangedSuccessView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/09/2023.
//

import SwiftUI

struct PasswordChangedSuccessView: View {
    @Binding var isBackToRoot: Bool
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                Image("Sticker")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100,height: 100)
                    .padding(.bottom,22)
                
                Text("Password Changed!")
                    .font(.custom(CustomFontInter.Bold, size: 26))
                Text("Your password has been changed successfully.")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .multilineTextAlignment(.center)
                
                Button {
                    isBackToRoot = false
                    NavigationUtil.popToRootView()
                } label: {
                    Text("Back to Login")
                }
                .buttonStyle(PrimaryButton())
                .padding(.top,33)
            }
            .padding(.horizontal,24)
            
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
        }
    }
}

struct PasswordChangedSuccessView_Previews: PreviewProvider {
    static var previews: some View {
        PasswordChangedSuccessView(isBackToRoot: .constant(false))
    }
}
