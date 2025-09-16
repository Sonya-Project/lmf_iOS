//
//  TermConditionPrivacyPolicyView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 22/11/2023.
//

import SwiftUI
import WebKit

struct TermConditionPrivacyPolicyView: View {
    
    @Environment (\.dismiss) var dismiss
    var title: String
    var url: String
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                topNav
                LMFWebView(url: URL(string: url)!)
            }
            
            .navigationBarBackButtonHidden()
        }
    }
    
    var topNav: some View {
        HStack(spacing: 23) {
            Button {
                dismiss()
            } label: {
                Image("Cross")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            }
            
            Text(title)
                .font(.custom(CustomFontInter.Bold, size: 18))
            
            Spacer()
        }
        .padding(.horizontal,24)
    }
}

struct LMFWebView: UIViewRepresentable {
    let url: URL

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        // This space can be left blank
    }

    class Coordinator: NSObject, WKNavigationDelegate {
        let parent: LMFWebView

        init(_ parent: LMFWebView) {
            self.parent = parent
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            print("Webview started loading.")
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            print("Webview finished loading.")
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print("Webview failed with error: \(error.localizedDescription)")
        }
    }
}

