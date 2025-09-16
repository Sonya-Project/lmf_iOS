//
//  BlogCardView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

@MainActor
struct BlogCardView: View {
    var image: String
    var title: String
    var isRating: Bool
    var rating: Int
    var category: String
    private let totalRate: Int = 5
    
    init(image: String,
         title: String) {
        self.image = image
        self.title = title
        self.isRating = false
        self.rating = 0
        self.category = ""
    }
    
    init(image: String,
         title: String,
         rate: Int) {
        self.image = image
        self.title = title
        self.isRating = true
        self.rating = rate
        self.category = ""
    }
    
    init(image: String,
         title: String,
         category: String,
         rate: Int) {
        self.image = image
        self.title = title
        self.isRating = true
        self.rating = rate
        self.category = category
    }
    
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
                .frame(width: proxy.frame(in: .global).width - 20)
                .frame(height: 100)
                .clipped()
                .cornerRadius(12, corners: .allCorners)
                
                if category != "" {
                    Text(category)
                        .font(.custom(CustomFontInter.SemiBold, size: 9))
                        .lineLimit(1)
                        .foregroundStyle(ThemeColor.unSelectedGray)
                        .padding(.top,7)
                }
                
                Text(title)
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(.black)
                    .padding(.top,7)
                
                if isRating {
                    HStack(spacing: 0) {
                        ForEach(1...totalRate,id: \.self) { index in
                            if self.rating >= totalRate {
                                Image(systemName: "star.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 10)
                                    .foregroundColor(.yellow)
                            } else if index <= self.rating{
                                Image(systemName: "star.fill")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 10)
                                    .foregroundColor(.yellow)
                            } else {
                                Image(systemName:"star")
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 10)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding(.top,7)
                }
                Spacer()
                
            }
            .padding(.top,10)
            .padding(.horizontal,10)
            .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.6)))
            .shadow(color: Color.black.opacity(0.1),radius: 10,y: 4)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 175)
    }
}

//#Preview {
//    ZStack {
//        Color.black
//        BlogCardView(image: "profile-pic", title: "Web Development")
//            .frame(height: 170)
//            .frame(width: 180)
//    }
//}
