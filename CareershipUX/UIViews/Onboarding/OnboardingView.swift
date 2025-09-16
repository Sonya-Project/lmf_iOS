//
//  OnboardingView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 11/09/2023.
//

import SwiftUI
import AVKit

struct OnboardingView: View {
    
    @State private var isScreenLoaded = false

     var body: some View {
         ZStack {
             Group {
                 if isScreenLoaded {
                     onboardingScreenAfterLoading
                 } else {
                     onboardingScreenBeforeLoading
                 }
             }
         }
         .background(content: {
             Image("OnBoardingBackground")
                 .resizable()
                 .aspectRatio(contentMode: .fill)
                 .frame(width: UIScreen.main.bounds.width,height: UIScreen.main.bounds.height)
                 .ignoresSafeArea()
                 .overlay {
                     LinearGradient(colors: [Color(UIColor(red: 1, green: 0.243, blue: 0.29, alpha: 0.3)),Color(UIColor(red: 0, green: 0, blue: 0, alpha: 0.7))], startPoint: .top, endPoint: .bottom)
                 }
                 .ignoresSafeArea()
         })
         .onAppear {
             DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                 isScreenLoaded = true
             }
         }
     }
    
    var onboardingScreenAfterLoading: some View {
        VStack {
            Image("Logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: UIScreen.main.bounds.width * 0.6)
                .padding(.top, 24)
            
            Spacer()
            Spacer()
            
            NavigationLink {
                LoginView()
            } label: {
                HStack {
                    Image(systemName: "envelope")
                        .foregroundStyle(.white)
                    Text("Login with Email")
                        .font(.custom(CustomFontInter.Bold, size: 15))
                        .foregroundStyle(.white)
                }
                .frame(width: UIScreen.main.bounds.width * 0.9,height: 54)
                .background(ThemeColor.blue)
                .clipShape(Capsule())
            }
            
            Spacer()
            
            Text("Do you have an account?")
                .foregroundColor(.white)
                .font(.custom(CustomFontInter.Medium, size: 15))
                .padding()
            
            NavigationLink {
                SignUpScreen()
            } label: {
                HStack {
                    Image("user-check")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 24,height: 24)
                    
                    Text("Register Now")
                        .foregroundStyle(.white)
                        .font(.custom(CustomFontInter.Bold, size: 15))
                }
                .frame(width: UIScreen.main.bounds.width * 0.9,height: 54)
                .background(ThemeColor.pink)
                .clipShape(Capsule())
                .padding(.bottom,24)
            }
            
            HStack {
                Text("Powered By")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .foregroundColor(.white)
                
                Image("logo_lmf")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40,height: 40)
            }

        }
    }
    
    var onboardingScreenBeforeLoading: some View {
        VStack {
            
            Image("Logo")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: UIScreen.main.bounds.width * 0.6)
                .padding(.top, 24)
            
            Spacer()
            
            HStack {
                Text("Powered By")
                    .font(.custom(CustomFontInter.Bold, size: 16))
                    .foregroundColor(.white)
                
                Image("logo_lmf")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40,height: 40)
            }
        }
    }
}

struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView()
    }
}
