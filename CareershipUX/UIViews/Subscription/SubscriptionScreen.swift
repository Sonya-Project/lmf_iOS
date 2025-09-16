//
//  SubscriptionScreen.swift
//  CareershipUX
//
//  Created by Apple on 14/09/2022.
//

import SwiftUI

struct SubscriptionScreen: View {
    
    @State private var accessCODE = ""
    
    
    @State private var currentSelection = ""
    
    @State var isPackageOne = false
    @State var isPackagetwo = false
    @State var isAccessCode = false
    @State var isFreeTrial = false
   //@State var isPayplOn = true
    @State var shouldNavtoHome = false
    @StateObject var viewModel = SubsViewModel()

    let layoutCategory = [
        GridItem(.adaptive(minimum: 100))
    ]

    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var btnBack = CustomBackButton()
       
    
    @StateObject private var model = SwiftWKWebViewModel()
        
    
    
    var body: some View {
        
    VStack{
            //MARK: Background and top nav back icon
            
//        NavigationLink(
//                 destination:  PayPalWKWebView2(url: viewModel.currentPayPal, currentState: $viewModel.isActiveForVerification),
//                 isActive: $viewModel.gtPaypalUrl
//             ) {
//                 EmptyView() // Hidden NavigationLink
//             }
        
        ZStack{
            Image("upper_lines")
                .scaledToFill()
                .frame(width: UIScreen.main.bounds.width, height:30, alignment: .top)
                .ignoresSafeArea()
            HStack{
                
                CustomBackButton()
                    .frame( alignment: .leading)
                    .padding(.leading,10)
                
                Text("")
                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                    .frame(width: UIScreen.main.bounds.width-100, alignment: .center)
                    .offset(x:-10)
                
                Text("")
            }
            .frame(width: UIScreen.main.bounds.width, height:30, alignment: .leading)
            
        }//:End of top lines and back button
        
        
        if viewModel.subTrue
        {
            Text("You are a subscribed User")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
            Spacer()
        }
        else
        {
            
            //MARK: - Screen Content
       
             //  Image("img_interesttag_level")
//                   .resizable()
//                   .scaledToFill()
//                   .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,height: 10, alignment: .center)
              
               //MARK: Title Texts
            Text("Choose your Subscription Plan")
                .font(.custom(CustomFontInter.Medium, size: CustomFontSize.xl_large))
                .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
                
        if viewModel.hasData{
            
            if viewModel.currentValue.count ?? 0 > 0
            {
          SelectionView.init(currentTitle:Binding.constant("       \(viewModel.currentValue[0].name ?? "")            £\(viewModel.currentValue[0].value ?? 0)"),isSelected: $isPackageOne)
            .onTapGesture {
               
                  isPackageOne = true
                  isPackagetwo = false
                  isAccessCode = false
                  isFreeTrial = false
            }
        
            SelectionView.init(currentTitle:Binding.constant("       \(viewModel.currentValue[1].name ?? "")            £\(viewModel.currentValue[1].value ?? 0)"),isSelected: $isPackagetwo)
            .onTapGesture {
                isPackageOne = false
                isPackagetwo = true
                isAccessCode = false
                isFreeTrial = false
            }
        }
    }
        
     Text("Or subscribe with")
         .foregroundColor(.black)
         .lineLimit(2)
         .multilineTextAlignment(.leading)
         .font(.custom(CustomFontInter.Regular, size: CustomFontSize.small))
         .frame(width: UIScreen.main.bounds.width-UIUXMargin.large_xxll,alignment: .leading)
        // .padding(.bottom)
        
        SelectionView.init(currentTitle:Binding.constant("       Access Code            "),isSelected:$isAccessCode )
            .onTapGesture {
                isPackageOne = false
                isPackagetwo = false
                isAccessCode = true
                isFreeTrial = false
            }
        if isAccessCode{
            
            CustomTextField.init(titleText: "Enter Access Code", descriptionText: $accessCODE)
            
        }
    
        SelectionView.init(currentTitle:Binding.constant("       Or continue with free 7 days trial"),isSelected:$isFreeTrial)
            .onTapGesture {
                isPackageOne = false
                isPackagetwo = false
                isAccessCode = false
                isFreeTrial = true
            }
             
//               if viewModel.hasData{
//               ScrollView(.vertical){
//               LazyVGrid.init(columns: layoutCategory, spacing: 20){
//                   ForEach($viewModel.currentValue,id:\.self){
//                       item in
//
//                IterestScreenItem.init(currentObject:item)
//
//                   }
//                }
//            }
//        }
  
            
            Spacer()
    
            //MARK: Reset button
            
           Group{
               
               CustomButtonPink(buttonText: "Next")
                   .padding()
               .onTapGesture {
               
                 
                   if isAccessCode{
                       
                       viewModel.postIAccess(par: accessCODE)
                   }
                   
                   if isFreeTrial{
                       self.presentationMode.wrappedValue.dismiss()
                   }
                   
                   if isPackageOne{
                      
                       viewModel.createSubscription(par: viewModel.currentValue[0].paypalPlanID?.description ?? "")
                       
                   }
                   
                   if isPackagetwo{
                       viewModel.createSubscription(par: viewModel.currentValue[1].paypalPlanID?.description ?? "")
                   }

                   
                  }
               
            
//                .alert(isPresented: $viewModel.showAlert) {
//                           Alert(title: Text(viewModel.alertTxt))
//                    }
                }
        
        }
      
        
          //:End of content screen ScrollView
           
            
            
          
        }
        
        
        .onAppear()
        {
            viewModel.getSubscriptionStatus(par: ["":""])
        }
       
        .overlay {
            
           
            
            if viewModel.gtPaypalUrl{
               
                ZStack{
                    
                    VStack{
                        
                    }
                    .frame(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height, alignment: .center)
                    .background(.white)
                    
                    SwiftWKWebView(urlP: viewModel.currentPayPal.data?.links[0].href ?? "",currentS: $viewModel.gtPaypalUrl)
                    
                       .frame(width: UIScreen.main.bounds.width-40, height: UIScreen.main.bounds.height-140, alignment: .center)
                       .background(.white)
                       .cornerRadius(18)
                       .shadow(radius: 5)
                          .onAppear {
                              model.loadUrl(urlS: viewModel.currentPayPal.data?.links[0].href ?? "")
                          }
                          
                          
              }
            }
            
            if viewModel.isSubscribedENded
            {
                VStack{
                    
                    Spacer()
                    
                    VStack{
                        
                        Text("")
                            .foregroundColor(.black)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                            .padding(.top,5)
                        
                        Text("You are a subscribed user now.Kindly click next to continue")
                            .foregroundColor(.black)
                            .lineLimit(8)
                            .minimumScaleFactor(0.5)
                            .multilineTextAlignment(.center)
                            .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.small))
                            .frame(width: UIScreen.main.bounds.width-80)
                            .padding(.top,5)
                        Spacer()
                        HStack{
                            
                     
                            
                            
                            ZStack{
                                
                                Capsule()
                                    .fill(ThemeColor.pink)
                                   // .foregroundColor(ThemeColor.pink)
                                    .padding(.vertical,10)
                                    .padding(.trailing,10)
                                Text("Next")
                                    .font(.custom(CustomFontInter.SemiBold, size: CustomFontSize.medium))
                                    .foregroundColor(.white)
                                
                            }
                            .frame(width: UIScreen.main.bounds.width*0.55, height: 60, alignment: .trailing)
                            .onTapGesture {
                                self.presentationMode.wrappedValue.dismiss()
                            }
                           
                           // .background(ThemeColor.pink)
                        }
                        
                        //.background(.black)
                      
                      
                        
                        
                      
                    }
                    .frame(width: UIScreen.main.bounds.width-50, height: UIScreen.main.bounds.width-200, alignment: .center)
                    .background(.white)
                    .cornerRadius(18)
                    .shadow(radius: 5)
                    Spacer()
                    
                }
            .frame(width: UIScreen.main.bounds.width, height:  UIScreen.main.bounds.height, alignment: .center)
            .background(Color("BackgroundMain-blurr"))
            
            }
            
            if (viewModel.showProgress)
            {
                ShadowedProgressViews()
            }
            
        }
        .alert(isPresented: $viewModel.showAlert)
                {
                    Alert(title: Text(viewModel.alertTxt))
                }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
       
      // .ignoresSafeArea()
        .background(ThemeColor.background)
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        //.navigationBarItems(leading: btnBack)
    }
}

struct SubscriptionScreen_Previews: PreviewProvider {
    static var previews: some View {
        SubscriptionScreen()
    }
}

import WebKit

struct SwiftWKWebView: UIViewRepresentable {
    
    let webView: WKWebView

    var urlS : String

    @Binding var currentStat : Bool
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self, didFinis: {
            self.currentStat = false
        })
    }
    
    init(urlP:String,currentS:Binding<Bool>) {
        self._currentStat = currentS
        self.urlS = urlP
           webView = WKWebView(frame: .zero)
           webView.load(URLRequest(url: URL(string: urlS)!))
       }

       func makeUIView(context: Context) -> WKWebView {
           webView
       }
       func updateUIView(_ uiView: WKWebView, context: Context) {
           webView.navigationDelegate = context.coordinator
           webView.load(URLRequest(url: URL(string: urlS)!))
       }
    
   
    
    
    class Coordinator: NSObject, WKNavigationDelegate {
           let parent: SwiftWKWebView
           
        var didFinis:()->Void
        
        init(_ parent: SwiftWKWebView,didFinis:@escaping () -> Void) {
            self.didFinis = didFinis
               self.parent = parent
           }
           
           func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
               print("Done loading")
               if let url = webView.url?.absoluteString{
                       print("url = \(url)")
                  if url.contains("https://app.lmfnetwork.com/main/subscription-cancelled")
                    {
                      didFinis()
                    }
                   if url.contains("https://app.lmfnetwork.com/main/subscription-succeed")
                     {
                       didFinis()
                     }
                   
              
               
                   
                   }
           }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            
        }
        
        func webView(_ webView: WKWebView, didCommit navigation: WKNavigation!) {
            
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            // TODO
            decisionHandler(.allow)
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
            // TODO
            decisionHandler(.allow)
        }
       }
}




final class SwiftWKWebViewModel: ObservableObject {

    @Published var urlString = ""

    let webView: WKWebView
    init() {
        webView = WKWebView(frame: .zero)
    }

    func loadUrl(urlS:String) {
        guard let url = URL(string: urlS) else {
            return
        }
        webView.load(URLRequest(url: url))
    }
    
    
    
   
}

