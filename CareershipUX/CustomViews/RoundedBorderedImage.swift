//
//  RoundedBorderedImage.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct RoundedBorderedImage: View {
    var image: String
    var size: CGSize
    var id: Int
    @State var isNavigating: Bool = false
    var body: some View {
        NavigationLink(
                 destination: ProfileView(id: id, canEdit: false, canConnected: true),
                 isActive: $isNavigating
             ) {
                 EmptyView() // Hidden NavigationLink
             }

        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 12)
                .fill(ThemeColor.unSelectedGray)
                .frame(width: size.width,height: size.height)
                .overlay {
                    Circle()
                        .fill(RadialGradient(gradient: Gradient(colors: [.randomC(),.black]), center: .center, startRadius: 1, endRadius: size.width/0.2))
                        .overlay(Circle().stroke(Color.black.opacity(1),lineWidth: 2))
                }
           //size.width - ((size.width)/2))
        }
        .scaledToFill()
        .frame(width: size.width,height: size.height)
        .clipShape(Circle())
        .overlay {
            Circle().stroke(Color.white.opacity(0.6),lineWidth: 4)
        }
        .onTapGesture {
            isNavigating = true
        }
    }
}
//
//#Preview {
//    RoundedBorderedImage(image: "profile-pic", size: CGSize(width: 80, height: 80))
//}
