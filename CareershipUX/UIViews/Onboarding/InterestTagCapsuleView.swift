//
//  TagListView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 13/09/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct InterestTagCapsuleView: View {
    
    @State var tag: InterestTag
    
    var body: some View {
        HStack(spacing: 8) {
            
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(tag.image ?? "")")).onSuccess { image, data, cache in
            }
            .resizable()
            .placeholder {
                ProgressView()
                    .frame(width: 16,height: 16)
                
            }
            .frame(width: 22,height: 22)
            
            Text(tag.name ?? "")
                .font(.custom(CustomFontInter.Medium, size: 14))
                .foregroundStyle(tag.isSelected ? Color.white : Color.black)
            
        }
        .padding(.horizontal,20)
        .padding(.vertical,16)
        .background(
            Capsule()
                .fill(tag.isSelected ? ThemeColor.blue : Color.white.opacity(0.6))
        )
        .background(
            Capsule()
                .stroke(tag.isSelected ? ThemeColor.tagedBorder : ThemeColor.lightBlue)
        )
    }
}
