//
//  CareershipUXApp.swift
//  CareershipUX
//
//  Created by Apple on 30/07/2022.
//

import SwiftUI

@main
struct CareershipUXApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject var onboardingViewModel = OnboardingViewModel()
    
    var body: some Scene {
        WindowGroup {
            if onboardingViewModel.isLoggedIn {
                if #available(iOS 16.0, *) {
                    NavigationStack {
                        TabBarView()
                    }
                } else {
                    NavigationView {
                        TabBarView()
                    }
                    .navigationViewStyle(.stack)
                }
            } else {
                NavigationView {
                    OnboardingView()
                }
                .navigationViewStyle(.stack)
            }
        }
    }
}
