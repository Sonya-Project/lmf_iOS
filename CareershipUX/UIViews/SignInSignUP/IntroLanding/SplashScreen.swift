//
//  SplashScreen.swift
//  CareershipUX
//
//  Created by Apple on 30/07/2022.
//

import SwiftUI

struct SplashScreen: View {
    
    @AppStorage("onboarding") var isOnboardingViewActive:Bool = true
    @State var timeRemaining = 10
    @Binding var changeSplsh : Bool
    
    
    let timer = Timer.publish(every: 2, on: .main, in: RunLoop.Mode.default).autoconnect()
    
    
    var body: some View {
        Text("")
            .onReceive(timer) { _ in
                changeSplsh = true
            }
        
        ZStack{
            VStack{
                ZStack{
                    Image("upper_lines")
                        .scaledToFill()
                        .ignoresSafeArea()
                }
                ZStack{
                    Image("CareerShip")
                        .scaledToFill()
                        .padding(.top)
                }
                ZStack{
                    Text("A Pathway to Success!")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.large))
                }
                Spacer()
                ZStack{
                    Image("bottom_lines")
                        .scaledToFill()
                        .padding(.top)
                        .zIndex(-1)
                    VStack{
                        HStack(){
                            Image("User5")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 70, height: 70)
                                .padding(.leading,30)
                                .shadow(radius: 5)
                                .offset(y:-20)
                            Image("User1")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .padding(.leading,40)
                                .shadow(radius: 5)
                                .offset( y: 30)
                            Spacer()
                            Image("User2")
                                .resizable()
                                .scaledToFill()
                                .padding(.leading,50)
                                .frame(width: 70, height: 70)
                                .shadow(radius: 5)
                            Spacer()
                        }
                        HStack{
                            Image("User3")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 70, height: 70)
                                .padding(.leading,30)
                                .shadow(radius: 5)
                                .offset(y:30)
                            Spacer()
                            Image("User4")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 70, height: 70)
                                .shadow(radius: 5)
                                .offset(y:30)
                            Spacer()
                        }
                    }
                    .frame(width: UIScreen.main.bounds.width,height: 150)
                }
                HStack{
                    Text("Powered by")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.large))
                    
                    Image("logo_lmf")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 50, height: 50, alignment:.trailing)
                        .shadow(radius: 5)
                }
                .padding(.top,20)
                .padding(.bottom,40)
            }
        }
        .background(Color.accentColor)
        .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        .navigationBarHidden(true)
        .navigationBarBackButtonHidden(true)
        
        
    }
}


struct SplashScreen_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreen( changeSplsh: Binding(projectedValue: .constant(true)))
    }
}

