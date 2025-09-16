//
//  AppDelegateContent.swift
//  CareershipUX
//
//  Created by Apple on 23/09/2022.
//

import Firebase
import FirebaseMessaging
import UserNotifications
import Foundation
import UIKit
import Network
import Combine
import SwiftUI


class AppDelegate: NSObject,UIApplicationDelegate {
    
    let gcmMessageIDKey = "gcm.message_id"
    private var cancellables = Set<AnyCancellable>()
    
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
        UNUserNotificationCenter.current().delegate = self
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert,.sound,.badge]) { granted, error in
            if let error = error {
                print(error.localizedDescription)
            }
            DispatchQueue.main.async {
                UIApplication.shared.registerForRemoteNotifications()
            }
            
        }
        
        if SocketIOManager.sharedInstance.status == .unspecified {
            SocketIOManager.sharedInstance.establishConnection()
        } else if SocketIOManager.sharedInstance.status == .disconnected {
            guard NetworkMonitor.shared.isReachable && UIApplication.shared.applicationState != .background else { return true}
            SocketIOManager.sharedInstance.establishConnection()
        }
        
        networkRechability()
        UITableView.appearance().backgroundColor = UIColor.clear
        
        
        UIFont.familyNames.forEach({ familyName in
let fontNames = UIFont.fontNames(forFamilyName: familyName)
print(familyName, fontNames)
        })
        
        
        return true
    }
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
          let sceneConfig: UISceneConfiguration = UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
          sceneConfig.delegateClass = SceneDelegate.self
          return sceneConfig
    }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable : Any]) async -> UIBackgroundFetchResult {
        if let messageID = userInfo[gcmMessageIDKey] {
            print("Message ID: \(messageID)")
        }
        
        print(userInfo)
        
        return UIBackgroundFetchResult.newData
    }
    
}


//MARK: FIREBASE MESSAGING DELEGATE
extension AppDelegate: MessagingDelegate {
    
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        let deviceToken: [String: String] = ["token": fcmToken ?? ""]
        udateToken(fcmToken ?? "")
    }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }
}

//MARK: NOTIFICATION CENTER DELEGATE
extension AppDelegate: UNUserNotificationCenterDelegate {
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, willPresent notification: UNNotification, withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        if SocketIOManager.sharedInstance.status == .disconnected {
            completionHandler([[.banner,.badge,.sound]])
        }
    }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
        
    }
    
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        NotificationCenter.default.post(name: NSNotification.Name("NotificationTapped"), object: nil)
        completionHandler()
    }
}


//MARK: NETWORK RECHABILITY
extension AppDelegate {
    
    func networkRechability() {
        NetworkMonitor.shared.startMonitoring()
    }
    
    
    func udateToken(_ token: String) {
        let parameter: [String: Any] = ["token":token]
        var requestData: Data = Data()
        do {
            requestData = try JSONSerialization.data(withJSONObject: parameter, options: .prettyPrinted)
        } catch let error {
            print(error.localizedDescription)
            return
        }
        
        NetworkManager.shared.postDataWithAuth(endpoint: .updateToken, params: requestData, type: UpdateTokenResponse.self).sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                print(error.localizedDescription)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                print(model.message ?? "")
            }
        }
        .store(in: &cancellables)
    }
    
}

/*
class AppDelegate: NSObject,UIApplicationDelegate {
    
    let gcmMessageIDKey = "gcm.message_id"
    
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        
        FirebaseApp.configure()
        Messaging.messaging().delegate = self
       
          // [END set_messaging_delegate]
          // Register for remote notifications. This shows a permission dialog on first run, to
          // show the dialog at a more appropriate time move this registration accordingly.
          // [START register_for_notifications]
          if #available(iOS 10.0, *) {
            // For iOS 10 display notification (sent via APNS)
            UNUserNotificationCenter.current().delegate = self

            let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
            UNUserNotificationCenter.current().requestAuthorization(
              options: authOptions,
              completionHandler: {_, _ in })
          } else {
            let settings: UIUserNotificationSettings =
            UIUserNotificationSettings(types: [.alert, .badge, .sound], categories: nil)
            application.registerUserNotificationSettings(settings)
          }

          application.registerForRemoteNotifications()
        
        
     if SocketIOManager.sharedInstance.status == .unspecified {
     SocketIOManager.sharedInstance.establishConnection()
     } else if SocketIOManager.sharedInstance.status == .disconnected {
     guard NetworkMonitor.shared.isReachable && UIApplication.shared.applicationState != .background else { return true}
     SocketIOManager.sharedInstance.establishConnection()
     }
     
     networkRechability()
        

        return true
    }
    
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any]) {
       // If you are receiving a notification message while your app is in the background,
       // this callback will not be fired till the user taps on the notification launching the application.
       // TODO: Handle data of notification
       // With swizzling disabled you must let Messaging know about the message, for Analytics
       // Messaging.messaging().appDidReceiveMessage(userInfo)
       // Print message ID.
       if let messageID = userInfo[gcmMessageIDKey] {
         print("Message ID: \(messageID)")
       }

       // Print full message.
       print(userInfo)
    
     }
    
    func application(_ application: UIApplication, didReceiveRemoteNotification userInfo: [AnyHashable: Any],
                      fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
       // If you are receiving a notification message while your app is in the background,
       // this callback will not be fired till the user taps on the notification launching the application.
       // TODO: Handle data of notification
       // With swizzling disabled you must let Messaging know about the message, for Analytics
       // Messaging.messaging().appDidReceiveMessage(userInfo)
       // Print message ID.
       if let messageID = userInfo[gcmMessageIDKey] {
         print("Message ID: \(messageID)")
       }

       // Print full message.
       print(userInfo)
       completionHandler(UIBackgroundFetchResult.newData)
     }
    
    func application(_ application: UIApplication, didFailToRegisterForRemoteNotificationsWithError error: Error) {
       print("Unable to register for remote notifications: \(error.localizedDescription)")
     }
    
    func application(_ application: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
     //  print("APNs token retrieved: \(deviceToken)")
        let tokenString = deviceToken.reduce("", {$0 + String(format: "%02X", $1)})
            print("DeviceToken::::::: \(tokenString)")
        UserDefaults.standard.set(tokenString, forKey: "deviceToken")
       // With swizzling disabled you must set the APNs token here.
       // Messaging.messaging().apnsToken = deviceToken
        
     }
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
          let sceneConfig: UISceneConfiguration = UISceneConfiguration(name: nil, sessionRole: connectingSceneSession.role)
          sceneConfig.delegateClass = SceneDelegate.self
          return sceneConfig
    }
    
    
}



extension AppDelegate: MessagingDelegate {
    
func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
    
    print("Firebase registration token: \(String(describing: fcmToken))")
    // DataManager.setFCMToken = fcmToken!
    UserDefaults.standard.set("\(String(describing: fcmToken  ?? ""))", forKey: "userFCM")
    
    print(UserDefaults.standard.object(forKey: "userFCM") as? String ?? "")
    
    let dataDict:[String: String] = ["token": fcmToken ?? ""]
    NotificationCenter.default.post(name: Notification.Name("FCMToken"), object: nil, userInfo: dataDict)
    // TODO: If necessary send token to application server.
    // Note: This callback is fired at each app startup and whenever a new token is generated.
}
}

@available(iOS 10, *)
extension AppDelegate: UNUserNotificationCenterDelegate {
    
    // Receive displayed notifications for iOS 10 devices.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
      withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
      let userInfo = notification.request.content.userInfo
      print(userInfo)
      
      // With swizzling disabled you must let Messaging know about the message, for Analytics
      // Messaging.messaging().appDidReceiveMessage(userInfo)
      // [START_EXCLUDE]
      // Print message ID.
      if let messageID = userInfo[gcmMessageIDKey] {
        print("Message ID: \(messageID)")
      }
      // [END_EXCLUDE]
      // Print full message.
      print(userInfo)
      /*
       
       
       [AnyHashable("google.c.sender.id"): 285889825661, AnyHashable("google.c.a.c_l"): Hi , AnyHashable("google.c.a.udt"): 0, AnyHashable("gcm.message_id"): 1633079432392228, AnyHashable("google.c.a.e"): 1, AnyHashable("google.c.a.ts"): 1633079432, AnyHashable("google.c.a.c_id"): 518541935249600180, AnyHashable("aps"): {
           alert =     {
               body = "test 2 check";
               title = "Hi ";
           };
           "mutable-content" = 1;
       }, AnyHashable("google.c.fid"): ec-RxRraFUB0qA_4SuvWXa, AnyHashable("gcm.n.e"): 1]
       
       
       
       */
      // Change this to your preferred presentation option
      completionHandler([[.alert, .sound]])
    }

    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
      let userInfo = response.notification.request.content.userInfo
   
      //let homepageViewController = Utils.getViewController(storyboard: StoryboardId.tabBarStoryBoardId, identifier: StoryboardId.tabBarContainerControllerId, viewController: TabbarContainerViewController.self)
     // let window = (UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate)?.window

  //
  //    if userInfo["navigation_type"] as! String == "event"{
  //        homepageViewController.openWithIndex = 1
  //    }
  //    else{
  //        homepageViewController.openWithIndex = 3
  //        homepageViewController.openNotificationsPage = true
  //    }
  //
  //
  //    window?.rootViewController = homepageViewController
  //    window?.makeKeyAndVisible()
  //
  //
      completionHandler()
    }
  }
*/
