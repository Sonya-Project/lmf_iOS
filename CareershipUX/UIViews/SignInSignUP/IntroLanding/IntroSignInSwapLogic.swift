//
//  LaunchAppContent.swift
//  CareershipUX
//
//  Created by Apple on 05/08/2022.
//

import SwiftUI

struct IntroSignInSwapLogic: View {
    
    @State private var changeSignIn = false
    
    @State var toSignIn = false
   
    var body: some View {
        ZStack{
            
        if toSignIn
            {
                SignInScreen()
            }
            else
            {
                IntroScreen(changeSplsh:$changeSignIn, navToSignIn: $toSignIn)
            }
        }.onAppear(){
            
        }
       
    }
}

struct IntroSignInSwapLogic_Previews: PreviewProvider {
    static var previews: some View {
        IntroSignInSwapLogic()
    }
}

