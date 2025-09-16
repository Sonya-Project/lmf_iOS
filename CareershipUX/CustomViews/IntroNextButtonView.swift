//
//  IntroNextButtonView.swift
//  CareershipUX
//
//  Created by Apple on 31/07/2022.
//

import SwiftUI

struct IntroNextButtonView: View{
    
   
    @Binding var currentS:Int
    
    
   
    var body: some View {
        HStack{
              
           
           
            
          
                
            switch currentS
                {
            case 0:
                
                ZStack{
               Image("ind_1")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 30 , height: 8)
                        .padding(.leading,40)
                }
                
                Spacer()
                
                ZStack{
                    Image("icon_next_1")
                             .resizable()
                             .scaledToFill()
                    .frame(width: 80  , height: 80, alignment: .leading)
                    .padding(.trailing,40)
                }
                
              
            case 1:
                ZStack{
               Image("ind_2")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 30 , height: 8)
                        .padding(.leading,40)
                }
                
                Spacer()
                
                ZStack{
                    Image("icon_next_2")
                             .resizable()
                             .scaledToFill()
                    .frame(width: 80  , height: 80, alignment: .leading)
                    .padding(.trailing,40)
                }
            case 2:
                ZStack{
               Image("ind_3")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 30 , height: 8)
                        .padding(.leading,40)
                }
                
                Spacer()
                
                ZStack{
                    Image("icon_next_3")
                             .resizable()
                             .scaledToFill()
                    .frame(width: 80  , height: 80, alignment: .leading)
                    .padding(.trailing,40)
                }
                
             default:
                ZStack{
               Image("ind_1")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 30 , height: 8)
                        .padding(.leading,40)
                }
                
                Spacer()
                
                ZStack{
                    Image("icon_next_1")
                             .resizable()
                             .scaledToFill()
                    .frame(width: 80  , height: 80, alignment: .leading)
                    .padding(.trailing,40)
                }
                }
                
               
            
            
        }
        .frame(width:UIScreen.main.bounds.width-20 , height: 100)
        .padding(.bottom,50)

    }
}



