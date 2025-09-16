//
//  PodCastCardView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct PodCastCardView: View {
    var image: String
    var title: String
    var time: String
    
    var body: some View {
        GeometryReader { proxy in
            VStack(alignment: .leading,spacing: 0) {
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(ThemeColor.unSelectedGray)
                        .frame(maxWidth: .infinity)
                        .frame(height: 115).overlay {
                            ProgressView()
                        }
                    
                }
               // .scaledToFill()
                .frame(width: proxy.frame(in: .global).width - 20)
                .frame(height: 100)
                .clipped()
                .cornerRadius(12, corners: .allCorners)
                
                Text(title)
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .foregroundStyle(.black)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .padding(.top,7)
                
                Text(time)
                    .font(.custom(CustomFontInter.SemiBold, size: 9))
                    .foregroundStyle(.gray)
                    .padding(.top,4)
                
                Spacer()
                
            }
            .padding(.top,10)
            .padding(.horizontal,10)

            .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.6)))
            .shadow(color: Color.black.opacity(0.1),radius: 10,y: 4)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 185)
    }
}

//#Preview {
//    PodCastCardView(image: "profile-pic", title: "Web Development", time: "1hour 30 minutes")
//}
