//
//  InterestSceenItems.swift
//  CareershipUX
//
//  Created by Apple on 17/08/2022.


import Foundation
import SwiftUI
import SDWebImageSwiftUI

struct IterestScreenItem: View{
   
    @Binding var currentObject : interestObj
   

    
//    @Binding var descriptionText:String
//    @FocusState private var textFieldIsFocused:Bool
//
    
    var body: some View {
        
        HStack{
            
            
             Text(currentObject.name ?? "")
               // .border(ThemeColor.background, width: 2)
              
               
        .padding(10)
           
                
        }
      
//        .border(Color(currentObject.isSelected ?? false ? "color_selected" :  "color_unselected" ), width: 1)
//        .background(Color(currentObject.isSelected ?? false ? "color_selected" :"color_shadow"))
        .border(Color(currentObject.isSelected ?? false ? .gray : .pink), width: 1)
        .background(Color(currentObject.isSelected ?? false ? .gray : .pink))
        .frame( height: 40)
        .cornerRadius(20)
        .onTapGesture {
           if (currentObject.isSelected==true)
            {
               currentObject.isSelected=false
           }
            else
            {
                currentObject.isSelected=true
            }
        }
        
        
    }
}


struct IterestScreenItem_Previews: PreviewProvider {
    static var previews: some View {
        IterestScreenItem(currentObject: Binding.constant(interestObj.init(id: 0, name: "first one", image: "", status: "", admin_id: 0, created_at: "", updated_at: "", isSelected: true)))
    }
}
