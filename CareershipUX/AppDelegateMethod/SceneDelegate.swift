//
//  SceneDelegate.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 15/10/2023.
//

import SwiftUI


class SceneDelegate: NSObject, UIWindowSceneDelegate {
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        print("sceneDidEnterBackground")
        SocketIOManager.sharedInstance.disconnect()
    }
    
    func sceneWillEnterForeground(_ scene: UIScene) {
        print("sceneWillEnterForeground")
        if SocketIOManager.sharedInstance.status == .disconnected {
            guard NetworkMonitor.shared.isReachable else { return }
            SocketIOManager.sharedInstance.establishConnection()
        }
    }
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        print("sceneDidBecomeActive")
    }
    
    func sceneWillResignActive(_ scene: UIScene) {
        print("sceneWillResignActive")
    }
    
}

