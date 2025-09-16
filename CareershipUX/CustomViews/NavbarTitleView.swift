//
//  NavbarTitleView.swift
//  CareershipUX
//
//  Created by Apple on 30/08/2022.
//

import Foundation
import SwiftUI


struct NavBarTitleView: View{
    
   
    @Binding var currentTitle:String
   
    var body: some View {


ZStack{
    Image("upper_lines")
        .scaledToFill()
        .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
        .ignoresSafeArea()
    HStack{

        CustomBackButton()
            .frame( alignment: .leading)
            .padding(.leading,10)
        
        Text(currentTitle)
            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
            .multilineTextAlignment(.center)
            .frame(width: UIScreen.main.bounds.width-100,height: 50, alignment: .center)
            .lineLimit(2)
            .offset(x:-10)
            .lineLimit(2)
        
        
        Text("")
    }
    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
    
}//:End of top lines and back button
    }
}
