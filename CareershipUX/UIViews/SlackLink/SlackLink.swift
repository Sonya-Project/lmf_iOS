//
//  SlackLink.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import SwiftUI

struct SlackLink: View {
   
    @State var currentState="first"
    @State var isTrueForMentor = false
    @State var isTrueForMentee = false
    var arrS = [1,2,3,4,5,67,88,9,0,0,8,65,4,3,34]
    @Environment(\.openURL) var openURL
  
    
    var body: some View {
        NavigationView{
        VStack{
           
            NavTitleWithoutBack.init(currentTitle: Binding.constant("Live Feeds"))
      
                   
                    
                    ScrollView(.vertical){
                       
                        
                        VStack{
                            
                            
                            Image("livefeed")
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100, alignment: .center)
                                .padding(.top,40)
                            Spacer()
                            
                            
                                VStack{
                              
                                    
                                      Text("See what LMF network is up to Setup your live feeds next time it will take you directly to the live feeds.")
                                          .font(.custom(CustomFontInter.Medium, size: CustomFontSize.medium))
                                          .foregroundColor(.black)
                                          .multilineTextAlignment(.center)
                                          .frame(width: UIScreen.main.bounds.width*0.90)
                                      
                                    
                                    
                                    ZStack{
                                        
                                        Capsule()
                                            .fill(ThemeColor.pink)
                                            //.foregroundColor(ThemeColor.pink)
                                            .padding(.vertical,10)
                                            .padding(.trailing,10)
                                      
                                        Text("Setup Live Feeds")
                                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                            .foregroundColor(.white)
                                        
                                    }
                                    .onTapGesture {
                                        openURL(URL(string: "https://lmfnetwork.slack.com/join/shared_invite/zt-9u66ylxt-QVI_FZzVWP_8WQ01cuH8~g#/shared-invite/email")!)
                                    }
                                    .frame(width: UIScreen.main.bounds.width*0.95, height: 70, alignment: .trailing)
                                  //  .onReceive(viewModel.didSendRequest) { _ in
                                               // presentationMode.wrappedValue.dismiss()
                                        
                                       
                                      //
                                     //       }
                                   // NavigationLink("",destination:MentoringFormABout2( goToNext: $goToNext),isActive: $goToNext)
                                     
                                }
                            
                        }
                        
                        
                    }
                    // .background(.orange)
                    
               
            
        
        
        }
        .onAppear(){
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
       // .navigationBarItems(leading: btnBack)
        .overlay {
            
        }
//        .alert(isPresented: $viewModel.showAlert)
//        {
//            Alert(title: Text(viewModel.alertTxt))
//        }
        }
    }
}

struct SlackLink_Previews: PreviewProvider {
    static var previews: some View {
        SlackLink()
    }
}
