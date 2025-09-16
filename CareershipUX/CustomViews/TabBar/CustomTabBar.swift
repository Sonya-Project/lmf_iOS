//
//  CustomTabBar.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/09/2023.
//

import SwiftUI



struct CustomTabBar: View {
    
    @Binding var selectedTab: Tab
    @Binding var badge: Int
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Tab.allCases,id: \.rawValue) { tab in
                Button {
                    selectedTab = tab
                } label: {
                    if tab == .connect {
                        VStack(spacing:9.6) {
                            Image("\(tab.rawValue)")
                                .resizable()
                                .renderingMode(.template)
                                .frame(width: 24,height: 24)
                                .foregroundColor(.white)
                                .offset(y: -4)
                            Text(tab.rawValue)
                                .font(.custom(CustomFontInter.Bold, size: 11))
                                .foregroundColor(.white)
                                .offset(y: -4)
                        }
                        .frame(width: 86,height: 84)
                        .background(
                            RoundedRectangle(cornerRadius: 17)
                                .fill(ThemeColor.pink)
                                .frame(width: 86,height: 84)
                                .offset(y: -4)
                        )
                    } else {
                        VStack(spacing:0) {
                            Image("\(tab.rawValue)_grey")
                                .resizable()
                                .renderingMode(.template)
                                .frame(width: 24,height: 24)
                                .foregroundColor(selectedTab == tab ? ThemeColor.pink : ThemeColor.lightPink)
                            Text(tab.rawValue)
                                .font(.custom(CustomFontInter.Bold, size: 11))
                                .foregroundColor(selectedTab == tab ? ThemeColor.pink : ThemeColor.lightPink)
                        }
                        .frame(maxWidth: .infinity)
                        .overlay(alignment: .topTrailing) {
                            if tab == .chat && badge > 0 {
                                Text("\(badge)")
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 4)
                                    .font(.custom(CustomFontInter.Bold, size: 10))
                                    .foregroundStyle(.white)
                                    .background(ThemeColor.pink)
                                    .clipShape(Circle())
                                    .offset(x: badge > 10 ? -6 : -10,y: -12)
                            }
                        }
                    }
                    
                }

            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 80)
        .background(RoundedCorner(radius: 30, corners: [.topLeft,.topRight]).fill(Color.white))
        .background {
            ThemeColor.background
                .frame(width: UIScreen.main.bounds.width,height: 80,alignment: .top)
        }
        
    }
}

#Preview {
    ZStack {
        Color.black
            .ignoresSafeArea()
        CustomTabBar(selectedTab: .constant(.connect),badge: .constant(0))
    }
}
