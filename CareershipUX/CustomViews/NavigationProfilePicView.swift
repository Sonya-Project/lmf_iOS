//
//  NavigationProfilePicView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 14/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI
import Combine

struct NavigationProfilePicView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    
    var body: some View {
        NavigationLink {
            ProfileView()
                .environmentObject(profile)
        } label: {
            WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(profile.profile?.image ?? "")")).onSuccess { image, data, cache in
            }
            .resizable()
            .placeholder {
                RoundedRectangle(cornerRadius: 12)
                    .fill(.white)
                    .frame(width: 40,height: 40)
                
            }
            .scaledToFill()
            .frame(width: 40,height: 40)
            .cornerRadius(12, corners: .allCorners)
        }
    }
}

#Preview {
    NavigationProfilePicView()
}
