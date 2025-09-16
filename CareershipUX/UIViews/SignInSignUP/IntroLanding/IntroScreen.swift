//
//  IntroScreen.swift
//  CareershipUX
//
//  Created by Apple on 31/07/2022.
//

import SwiftUI

struct IntroScreen: View {
    
    @State private var currentIndex = 0
    @AppStorage("onboarding") var isOnboardingViewActive:Bool = false
    
    @Binding var changeSplsh : Bool
    @Binding var navToSignIn : Bool
    
    var body: some View {
        
        ZStack{
               
        VStack{
                

            ZStack(alignment:.trailing){
                
                Image("upper_lines")
                .scaledToFill()
                .ignoresSafeArea()
                
                Button(action:skipAction){
                Text("Skip")
                .padding(20)
                .foregroundColor(Color.black)
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                }
                .padding(.trailing,20)
                .padding(.bottom,20)
               
                }
            
    VStack{
                
                
    TabView{
                
                
        IntroTabView.init(titleText: "Build Your Confidence", descriptionText: "Discover the life skills you need to succeed through masterclasses and events.", pageNumber: 1, content: {
                    
                })
        .tabItem {
                  
                }
        .task({
          currentIndex = 0
        })
        .onAppear()
            
        IntroTabView.init(titleText:"Level Up Your Careers", descriptionText: "Dare to aim bigger and take your career into your own hands.", pageNumber: 2, content: {
                        
                    })
        .task({
          currentIndex = 1
        })
            .tabItem {
                      
                    }
            
        IntroTabView.init(titleText: "Lead the Conversations", descriptionText:"Drive change through mentoring and personal development.", pageNumber: 3, content: {
                        
                    })
            .tabItem {
                      
                    }
            .task({
              currentIndex = 2
            })
            
                
            
                
                }
            .tabViewStyle(.page(indexDisplayMode: .never))
        if currentIndex == 0
        {
        IntroNextButtonView(currentS: $currentIndex)
        }
        else if currentIndex == 1
        {
        IntroNextButtonView(currentS: $currentIndex)
            
        }
        else if currentIndex == 2
        {
        IntroNextButtonView(currentS: $currentIndex)
                .onTapGesture {
                    navToSignIn = true
                }
        }
                
             
                }
    
            
            
              

             }
            }
            .background(Color.accentColor)
            .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
         
    }
    
    func skipAction(){
       navToSignIn = true
    }
}

struct IntroScreen_Previews: PreviewProvider {
    static var previews: some View {
        IntroScreen(changeSplsh:Binding.constant(true), navToSignIn: Binding.constant(true))
    }
}

//
