//
//  CustomBackButton.swift
//  CareershipUX
//
//  Created by Apple on 18/08/2022.
//

import Foundation
import SwiftUI

struct CustomBackButton:View{
    
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var body: some View{
        
        Button(action: {
               self.presentationMode.wrappedValue.dismiss()
               })
            {
                   
            ZStack {
                    
                Rectangle()
                    .cornerRadius(12)
//                    .foregroundColor(Color("color_icon_back"))
                    .foregroundColor(Color.gray)
                    .frame(width: 42, height: 42, alignment: .center)
                
                Image("icon_back")
                    .resizable()
                    .scaledToFit()
                    .padding(.vertical,12)
                    .frame(width: 40, height: 40, alignment: .center)
                    
                }
                .frame(alignment: .leading)
                    
            }
        
        }
    }
    
struct CustomBackButton_Previews:PreviewProvider{
    static var previews: some View {
        //StartQuizScreen( isCOurseDetailActive: Binding.constant(false))
        CustomBackButton()
    }
}

