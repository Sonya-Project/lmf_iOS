//
//  PayPalWebView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/11/2023.
//

import Foundation
import WebKit
import SwiftUI

struct PayPalWKWebView: UIViewRepresentable {
    
    let webView: WKWebView
    var url : String
    
    @Binding var currentState : Bool
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self, didFinish: {
            self.currentState = false
        })
    }
    
    init(url:String,currentState:Binding<Bool>) {
        self._currentState = currentState
        self.url = url
        webView = WKWebView(frame: .zero)
        webView.load(URLRequest(url: URL(string: url)!))
    }
    
    func makeUIView(context: Context) -> WKWebView {
        webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: URL(string: url)!))
    }
    
    
    
    
    class Coordinator: NSObject, WKNavigationDelegate {
        let parent: PayPalWKWebView
        
        var didFinish:()->Void
        
        init(_ parent: PayPalWKWebView,didFinish:@escaping () -> Void) {
            self.didFinish = didFinish
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            print("Done loading")
            if let url = webView.url?.absoluteString{
                print("url = \(url)")
                if url.contains("https://app.lmfnetwork.com/main/subscription-cancelled") {
                    didFinish()
                }
                
                if url.contains("https://app.lmfnetwork.com/main/subscription-succeed") {
                    didFinish()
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


struct PayPalWKWebView2: UIViewRepresentable {
    let url: LinkPP
    @Binding var currentState: Bool
    
    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: PayPalWKWebView2
        
        init(_ parent: PayPalWKWebView2) {
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            print("Done loading")
            if let url = webView.url?.absoluteString {
                print("url = \(url)")
                if url.contains("https://app.lmfnetwork.com/main/subscription-cancelled") ||
                    url.contains("https://app.lmfnetwork.com/main/subscription-succeed") {
                    DispatchQueue.main.async {
                        self.parent.currentState = false
                    }
                }
            }
        }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print("Failed to load: \(error.localizedDescription)")
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            decisionHandler(.allow)
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
            decisionHandler(.allow)
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        if let url = URL(string: url.href ?? "" ) {
            webView.load(URLRequest(url: url))
        }
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        // Prevent reloading unless necessary
        if webView.url?.absoluteString != url.href ?? "", let newURL = URL(string: url.href ?? "") {
            webView.load(URLRequest(url: newURL))
        }
    }
}
