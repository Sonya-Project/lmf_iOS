//
//  EventCardView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct EventCardView: View {
    
    var image: String
    var name: String
    var description: String
    var startDate: String
    var time: String
    
    var body: some View {
        HStack(alignment: .top,spacing: 0) {
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
            }
            .resizable()
            .placeholder {
                RoundedRectangle(cornerRadius: 12)
                    .fill(ThemeColor.unSelectedGray)
                    .frame(width: 126.58)
                    .frame(height: 86).overlay {
                        ProgressView()
                    }
                
            }
            .scaledToFill()
            .frame(width: 126.58,height: 86)
            .clipped()
            .cornerRadius(12, corners: .allCorners)
            
            
            VStack(alignment: .leading,spacing:0) {
                Text(name)
                    .font(.custom(CustomFontInter.SemiBold, size: 14))
                    .padding(.top,6)
                Text(description)
                    .lineLimit(4)
                    .multilineTextAlignment(.leading)
                    .font(.custom(CustomFontInter.Medium, size: 8))
                    .foregroundStyle(.gray)
                    .padding(.top,5)
                Text(startDate)
                    .font(.custom(CustomFontInter.SemiBold, size: 10))
                    .foregroundStyle(Color(uiColor: UIColor(red: 51/255, green: 51/255, blue: 51/255, alpha: 1)))
                    .padding(.top,7)
                
                HStack(spacing: 0){
//                    Text(self.timeString(date: time))
//                        .font(.custom(CustomFontInter.SemiBold, size: 10))
//                        .foregroundStyle(Color(uiColor: UIColor(red: 51/255, green: 51/255, blue: 51/255, alpha: 1)))
                    Spacer()
//                    ZStack{
//                        ForEach(0...5,id:\.self) { index in
//                            if index == 5 {
//                                
//                                Circle()
//                                    .fill(ThemeColor.pink)
//                                    .frame(width: 22,height: 22)
//                                    .shadow(color:Color.black.opacity(0.1),radius: 4)
//                                    .overlay {
//                                        Text("24+")
//                                            .font(.custom(CustomFontInter.SemiBold, size: 5))
//                                            .foregroundStyle(.white)
//                                    }
//                                    .offset(x: CGFloat(index * 11))
//                            } else {
//                                RoundedBorderedImage(image: "profile-pic", size: CGSize(width: 22, height: 22))
//                                    .offset(x: CGFloat(index * 11))
//                            }
//                        }
//                    }
//                    .offset(x:-50)
                }
            }
            .padding(.horizontal,16)
        }
        .padding(7)
        .background(RoundedRectangle(cornerRadius: 15).fill(Color.white.opacity(0.6)))
    }
    
    func timeString(date: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'hh:mm:ss.SSSZ"
        let date = formatter.date(from: date)
        formatter.dateFormat = "hh:mm a"
        return formatter.string(from: date ?? Date())
    }
}

//#Preview {
////    EventCardView()
//    EventCardListView()
//}
