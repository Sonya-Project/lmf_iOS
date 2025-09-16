//
//  LaunchAppContent.swift
//  CareershipUX
//
//  Created by Apple on 05/08/2022.
//

import SwiftUI

struct LaunchAppSession: View {
    
    @State private var changeSplash = false
    @AppStorage("onboarding") var isOnboardingViewActive:Bool = true
    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    
    var body: some View {
        ZStack{
            
            if changeSplash
            {
                if isOnboardingViewActive
                {
                    NavigationView{
                        IntroSignInSwapLogic()
                    }
                }
                else
                {
                    if isHomeViewActive
                    {
                        BottomBar()
                    }
                    else
                    {
                        NavigationView{
                            SignInScreen()
                        }
                    }
                }
            }
            else
            {
                SplashScreen( changeSplsh: $changeSplash)
            }
        }.onAppear(){}
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct LaunchAppSession_Previews: PreviewProvider {
    static var previews: some View {
        LaunchAppSession()
    }
}
