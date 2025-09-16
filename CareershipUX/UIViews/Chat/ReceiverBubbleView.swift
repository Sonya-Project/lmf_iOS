//
//  ReceiverBubbleView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 11/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ReceiverBubbleView: View {
    var message: String
    var time: String
    var type: String
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .trailing, spacing: 4) {
                
                if type == "document" {
                    displayDocument
                } else {
                    Text(message)
                        .font(.custom(CustomFontInter.Medium, size: 14))
                        .foregroundStyle(.black)
                }
                
                Text(time)
                    .font(.custom(CustomFontInter.SemiBold, size: 12))
                    .foregroundStyle(Color(uiColor: UIColor(red: 173/255, green: 181/255, blue: 189/255, alpha: 1)))
                
            }
            .padding(.horizontal,10)
            .padding(.vertical,10)
            .background(.white)
            .cornerRadius(16, corners: ([.topLeft,.topRight,.bottomRight]))
            .frame(maxWidth: UIScreen.main.bounds.width * 0.65, alignment: .leading)
            
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    var displayDocument: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(message)")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 12)
                .fill(ThemeColor.unSelectedGray)
                .frame(maxWidth: .infinity)
                .frame(height: 115)
                .overlay {
                    ProgressView()
                }
            
        }
        .scaledToFill()
        .clipped()
        .cornerRadius(12, corners: .allCorners)
    }
}

#Preview {
    ZStack {
        Color.black
        ReceiverBubbleView(message: "ChatGPT has thrusted AI into the cultural spotlight, drawing fresh developers’ interest in learning AI programming languages.", time: "10:45 AM", type: "document")
    }
}
