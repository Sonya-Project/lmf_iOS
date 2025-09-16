//
//  SenderBubbleView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 11/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct SenderBubbleView: View {
    var message: String
    var time: String
    var type: String
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 4) {
                if type == "document" {
                    displayDocument
                } else {
                    Text(message)
                        .font(.custom(CustomFontInter.Medium, size: 14))
                        .foregroundStyle(.white)
                }
                Text(time)
                    .font(.custom(CustomFontInter.SemiBold, size: 12))
                    .foregroundStyle(.white)
            }
            .padding(.horizontal,10)
            .padding(.vertical,10)
            .background(ThemeColor.blue)
            .cornerRadius(16, corners:([.topLeft,.topRight,.bottomLeft]))
            .frame(maxWidth: UIScreen.main.bounds.width * 0.65, alignment: .trailing)
            
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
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
    SenderBubbleView(message: "ChatGPT ", time: "10:45 AM", type: "text")
}
