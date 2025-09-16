//
//  AboutScreen.swift
//  CareershipUX
//
//  Created by Apple on 09/09/2022.
//

import SwiftUI

struct AboutScreen: View {
    
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack {
                navVarView
                ScrollView {
                    Text("\n\nLMF Network is a global careers & inclusion platform to build the confidence and careers of people through masterclasses, mentoring and meaningful connections whilst supporting organisations to become more diverse and inclusive.\n\nSince launching in 2018, we have upskilled over 20,000 people across 24 countries and launched the UK's largest mentoring programme with a 98% success rate.\n\nWe understand the intersection between confidence, careers and corporate culture and therefore are on a mission to build careers and confidence of 25,000 people by 2025.\n\nThe LMF platform was created after 3 years of direct consumer research and over 50,000 hours of inclusion discussions with leading organisations such as Babbel, Steady, PWC and Natwest Business, to name a few.")
                        .font(.custom(CustomFontInter.Regular, size: CustomFontSize.medium))
                        .multilineTextAlignment(.center)
                        .lineLimit(30)
                        .frame(width: UIScreen.main.bounds.width-20, alignment: .center)
                    
                    ZStack{
                        Image("back-11")
                            .resizable()
                            .scaledToFill()
                            .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                        VStack{
                            
                            Text("Mission")
                                .font(.custom(CustomFontInter.Bold, size: CustomFontSize.large))
                                .foregroundColor(.white)
                                .padding()
                            Text("We Believe That To Bridge The Skills And Gender Gap; We Need To Equip Women With The Confidence, Career Knowledge And Community To Succeed.")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding(.bottom,5)
                        }
                        .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .bottom)
                        
                    }
                    .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                    .padding()
                    
                    ZStack{
                        
                        Image("back-12")
                            .resizable()
                            .scaledToFill()
                            .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                        VStack{
                            
                            Text("Vision")
                                .font(.custom(CustomFontInter.Bold, size: CustomFontSize.large))
                                .foregroundColor(.white)
                                .padding()
                            Text("To Empower Every Person And Organisation To Achieve Their Version Of Success.")
                                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                .foregroundColor(.white)
                                .multilineTextAlignment(.center)
                                .padding(.bottom,5)
                        }
                        .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .bottom)
                        
                    }
                    .frame(width: UIScreen.main.bounds.width-40, height: 200, alignment: .center)
                    .padding(.bottom,60)
                    
                    ZStack{
                        
                        Image("back-13")
                            .resizable()
                            .scaledToFill()
                            .frame(width: UIScreen.main.bounds.width, height: 300, alignment: .bottom)
                        VStack{
                            
                            Text("LMF FOUNDER\r– SONYA BARLOW")
                                .frame(width: UIScreen.main.bounds.width, alignment: .leading)
                                .font(.custom(CustomFontInter.Bold, size: CustomFontSize.large))
                                .foregroundColor(.white)
                                .padding()
                            VStack{
                                Text("Sonya Barlow is the founder of @LMFnetwork-the careers platform & inclusion consultancy,a best-selling author and a BBC Radiopresenter. She has won numerous awards for the efforts,including being named Marie Claire's Future Shaper in 2020, Linkedin's Changemaker in 2021 and Top 50 Women in  Tech, EU 2022. She is on a mission to build the careers and confidence of 25,000 people by 2025, as well as embed inclusive cultures to ensure diversity.")
                                    .font(.custom(CustomFontInter.Regular, size: CustomFontSize.xx_small))
                                    .frame(width: UIScreen.main.bounds.width*0.6, alignment: .leading)
                                    .foregroundColor(.white)
                                    .multilineTextAlignment(.leading)
                                    .padding(.bottom,5)
                            }
                            .frame(width: UIScreen.main.bounds.width, alignment: .leading)
                            
                            Spacer()
                        }
                        .frame(width: UIScreen.main.bounds.width, height: 300, alignment: .leading)
                        
                    }
                    .frame(width: UIScreen.main.bounds.width, height: 300, alignment: .center)
                }
            }
            .navigationBarBackButtonHidden()
        }
    }
    
    var navVarView: some View {
        ZStack {
            Text("About Us")
                .font(.custom(CustomFontInter.Bold, size: 22))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 40)
        .overlay(alignment: .leading) {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            }
        }
        .padding(.horizontal,24)
    }
}
#Preview {
    AboutScreen()
}
