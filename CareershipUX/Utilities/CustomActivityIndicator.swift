//
//  CustomActivityIndicator.swift
//  CareershipUX
//
//  Created by Apple on 12/08/2022.
//

import Foundation
import SwiftUI

struct DarkBlueShadowProgressViewStyle: ProgressViewStyle {
    func makeBody(configuration: Configuration) -> some View {
        ProgressView(configuration)
            .frame(width: 100, height: 100, alignment: .center)
        
            .scaledToFill()
            .shadow(color: Color(red: 0, green: 0, blue: 0.6),
                    radius: 10.0, x: 1.0, y: 2.0)
    }
}

struct ShadowedProgressViews: View {
    var body: some View {
        VStack {
            ProgressView()
                .scaledToFill()
        }
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height, alignment: .center)
        .ignoresSafeArea()
        .background(ThemeColor.background.opacity(0.2))
        .progressViewStyle(DarkBlueShadowProgressViewStyle())
        .tint(.red)
    }
}
