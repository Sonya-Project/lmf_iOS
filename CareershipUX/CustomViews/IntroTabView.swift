//
//  IntroTabView.swift
//  CareershipUX
//
//  Created by Apple on 31/07/2022.
//

import SwiftUI

struct IntroTabView<Content: View>: View{
    
    var titleText:String
    var descriptionText:String
    var pageNumber:Int
    var content: ()-> Content
    
    init(titleText:String,descriptionText:String,pageNumber:Int,@ViewBuilder content: @escaping () -> Content) {
        self.titleText=titleText
        self.descriptionText=descriptionText
        self.pageNumber=pageNumber
        self.content=content
        
       }
    
    var body: some View {
        VStack{
            Text(titleText)
                .font(.custom(CustomFontInter.Bold, size: CustomFontSize.xx_large))
            
            Text(descriptionText)
                .foregroundColor(.gray)
                .lineLimit(2)
                .padding(UIUXMargin.medium)
                .multilineTextAlignment(.center)
                .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
            
            Spacer()
            
            Image("intro_\(pageNumber)")
                .resizable()
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll, height: (UIScreen.main.bounds.height/2)-120)
            
        }
        
    }
}


