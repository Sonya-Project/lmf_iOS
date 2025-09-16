//
//  GetStartedMentorMenteeView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 01/11/2023.
//

import SwiftUI

struct GetStartedMentorMenteeView: View {
    @EnvironmentObject var profile: TabBarViewModel
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack(spacing: 41) {
                Text("Join Mentorship Program")
                    .font(.custom(CustomFontInter.Bold, size: 24))
                
                Text("Get access to top rated mentors One on one conversations Lots of educational material")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .multilineTextAlignment(.center)
                
                NavigationLink {
                    BecomeMentorMenteeView()
                        .environmentObject(profile)
                } label: {
                    Text("Get Started")
                }
                .buttonStyle(PrimaryButton())
                .frame(width: 171)
            }
        }
    }
}

#Preview {
    NavigationView {
        GetStartedMentorMenteeView()
    }
}
