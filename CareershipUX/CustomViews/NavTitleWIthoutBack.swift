//
//  NavTitleWIthoutBack.swift
//  CareershipUX
//
//  Created by Apple on 05/09/2022.
//

import Foundation
import SwiftUI

struct NavTitleWithoutBack:View{
    
    
    @Binding var currentTitle:String
   
    var body: some View {


ZStack{
    Image("upper_lines")
        .scaledToFill()
        .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
        .ignoresSafeArea()
    HStack{

     
        
        Text(currentTitle)
            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
            .multilineTextAlignment(.center)
            .frame(width: UIScreen.main.bounds.width-100,height: 50, alignment: .center)
            .lineLimit(2)
           // .offset(x:-10)
            .lineLimit(2)
        
        
        Text("")
    }
    .frame(width: UIScreen.main.bounds.width, height:30, alignment: .center)
    
}//:End of top lines and back button
    }
}
