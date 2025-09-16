//
//  SubscriptionViewModel.swift
//  CareershipUX
//
//  Created by Apple on 14/09/2022.
//

import Foundation
import SwiftUI
import Combine

extension SubscriptionScreen{
    
    @MainActor class SubsViewModel: ObservableObject {

        private var cancellables = Set<AnyCancellable>()
        @Published var showProgress = false
        @Published var showAlert = false
        @Published var alertTxt = ""
        @AppStorage("homeScreen") var isHomeViewActive:Bool = false
       
        @Published var currentValue = [SubscriptionPlan]()
        //    @Published var showProgress = false
   //    @Published var showAlert = false
   //    @Published var alertTxt = ""
        @Published var hasData = false
   //    @Published var isActiveForForgot = false
        @Published var isActiveForVerification = false
   //    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
        @AppStorage("auth_token") var appAuthToken = ""
        @AppStorage("user_info") var appStorageUserInfo = Data()
        
        
        //paypal
        @Published var isSubscribedENded = false
        @Published var gtPaypalUrl = false
        @Published var currentPayPal = SubscriptionPaypalModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil)
        
        
    func createSubscription(par:String){
            
            self.showProgress = true
        NetworkManager.shared.postDataWithAuth(endpoint: .createSubscriptionPlan, params:convertModelToData(val:createSubscriptionP.init(paypal_plan_id: par)) ?? Data(), type: SubscriptionPaypalModel.self)
                .sink { completion in
                    
                    self.showProgress = false
                    
                    switch completion {
                    case .failure(let err as ResponseError):
                        
                       
                        self.showAlert = true
                        self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                        
                    case .finished:
                       
                       // self.showAlert = true
                       // self.alertTxt = "Finished with Success"
                        print("Finished")
                    case .failure(let eror):
                        self.showAlert = true
                        self.alertTxt = "Error:\(eror.localizedDescription)"
                        print("Error:\(eror.localizedDescription)")
                    }
                }
            
                receiveValue: { [weak self] modelValue in
                  
                    let valModel = modelValue as SubscriptionPaypalModel
                    self!.currentPayPal = valModel
                    self!.gtPaypalUrl = true
                    //self!.isActiveForVerification = true
                    //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //self?.appStorageUserInfo = modelData
                    //self?.appAuthToken = valModel.data?.authentication ?? ""
                    //self!.currentValue = valModel
                   
                }
                .store(in: &cancellables)
        
        }
        
        
        
    func postIAccess(par:String){
            
            self.showProgress = true
            NetworkManager.shared.postDataWithAuth(endpoint: .useAccessCode, params:convertModelToData(val:useAccesMod.init(code: par)) ?? Data(), type: interestObjRec.self)
                .sink { completion in
                    
                    self.showProgress = false
                    
                    switch completion {
                    case .failure(let err as ResponseError):
                        self.showAlert = true
                        self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    case .finished:
                       
                       // self.showAlert = true
                       // self.alertTxt = "Finished with Success"
                        print("Finished")
                    case .failure(let eror):
                        self.showAlert = true
                        self.alertTxt = "Error:\(eror.localizedDescription)"
                        print("Error:\(eror.localizedDescription)")
                    }
                }
            
                receiveValue: { [weak self] modelValue in
                  
                    let valModel = modelValue as interestObjRec
                    self!.isSubscribedENded = true
                    //self!.isActiveForVerification = true
                    //guard let modelData = try? JSONEncoder().encode(valModel) else { return }
                    //self?.appStorageUserInfo = modelData
                    //self?.appAuthToken = valModel.data?.authentication ?? ""
            
                    //self!.currentValue = valModel
                   
                }
                .store(in: &cancellables)
        
        }
        
        @Published var subTrue = false
        @Published var subMethod = ""
       func getSubscriptionStatus(par:[String:String]) {
                
           showProgress = true
           NetworkManager.shared.getDataWithAuth(endpoint: .getmySubsciption, params: "", type: SubscriptionStatus.self)
               .sink { completion in
                   
                   self.showProgress = false
                   
                   switch completion {
                   case .failure(let err as ResponseError):
                       
                       if err.statusCode == 404
                       {
                           self.getSubscriptionPlan(par: ["":""])
                           print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                       }
                       else
                       {
                       self.showAlert = true
                       self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                       print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                       }
                       
                   case .finished:
                       
                      
                      // self.showAlert = true
                      // self.alertTxt = "Finished with Success"
                       print("Finished")
                   case .failure(let eror):
                       self.showAlert = true
                       self.alertTxt = "Error:\(eror.localizedDescription)"
                       print("Error:\(eror.localizedDescription)")
                   }
               }
                
               receiveValue: { [weak self] modelValue in
                 
                   let valModel = modelValue as SubscriptionStatus
                   
                //   self!.currentValue = valModel.data ?? [SubscriptionPlan]()
                   
                 
                   if valModel.data?.subscriptionType=="deactivate"
                   {
                       self?.getSubscriptionPlan(par: ["":""])
                   }
                   else
                   if valModel.data?.subscriptionType=="trail"
                   {
                       self?.getSubscriptionPlan(par: ["":""])
                   }
                   else
                   if valModel.data?.status=="activate"
                   {
                       self!.subTrue = true
                       self!.subMethod = valModel.data?.method ?? ""
                   }
                   else
                   {
                       self?.getSubscriptionPlan(par: ["":""])
                   }
   //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
   //                self?.appStorageUserInfo = modelData
   //                self?.appAuthToken = valModel.data?.authentication ?? ""
                   self!.hasData = true
   //                self!.currentValue = valModel
                  
               }
               .store(in: &cancellables)
           }
        
        
       func getSubscriptionPlan(par:[String:String]) {
                
           showProgress = true
           NetworkManager.shared.getDataWithAuth(endpoint: .getSubscriptionPlan, params: "", type: SubscriptionPlanModel.self)
               .sink { completion in
                   
                   self.showProgress = false
                   
                   switch completion {
                   case .failure(let err as ResponseError):
                       self.showAlert = true
                       self.alertTxt = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                       print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                   case .finished:
                       
                      
                      // self.showAlert = true
                      // self.alertTxt = "Finished with Success"
                       print("Finished")
                   case .failure(let eror):
                       self.showAlert = true
                       self.alertTxt = "Error:\(eror.localizedDescription)"
                       print("Error:\(eror.localizedDescription)")
                   }
               }
                
               receiveValue: { [weak self] modelValue in
                 
                   let valModel = modelValue as SubscriptionPlanModel
                   
                   self!.currentValue = valModel.data ?? [SubscriptionPlan]()
   //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
   //                self?.appStorageUserInfo = modelData
   //                self?.appAuthToken = valModel.data?.authentication ?? ""
                   self!.hasData = true
   //                self!.currentValue = valModel
                  
               }
               .store(in: &cancellables)
           }
   }
   }


struct useAccesMod:Encodable,Decodable,Hashable {
    var code:String
}

struct createSubscriptionP:Encodable,Decodable,Hashable {
    var paypal_plan_id:String
}

struct SubscriptionPlanModel: Encodable,Decodable,Hashable {
    
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: [SubscriptionPlan]?
    let error: JSONNull?
    
}

// MARK: - Datum
struct SubscriptionPlan: Encodable,Decodable,Hashable {
    let id: Int?
    let name, status, intervalUnit: String?
    let value: Int?
    let productID, paypalPlanID: String?
    let adminID: Int?
    let createdAt, updatedAt: String?
    var isSelected:Bool?
    enum CodingKeys: String, CodingKey {
        case id, name, status
        case intervalUnit = "interval_unit"
        case value
        case productID = "product_id"
        case paypalPlanID = "paypal_plan_id"
        case adminID = "admin_id"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case isSelected = "jk"
    }
}

struct SubscriptionPaypalModel: Encodable,Decodable,Hashable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassPayPal?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassPayPal: Encodable,Decodable,Hashable {
    let status, id: String?
    let createTime: String?
    let links: [LinkPP]

    enum CodingKeys: String, CodingKey {
        case status, id
        case createTime = "create_time"
        case links
    }
}

// MARK: - Link
struct LinkPP: Encodable,Decodable,Hashable {
    let href: String?
    let rel, method: String?
}


struct SubscriptionStatus: Codable {
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: DataClassSubStat?
    let error: JSONNull?
}

// MARK: - DataClass
struct DataClassSubStat: Codable {
    let startDate, expiryDate: String?
    let id, userID: Int?
    let nextRenewalDate, renewalDate: String?
    let method: String?
    let accessCodeID: Int?
    let defaultID, planID: Int?
    let enableMonthlySub, renewal: String?
    let paypalUserID: Int?
    let status, subscriptionType, createdAt, updatedAt: String?

    enum CodingKeys: String, CodingKey {
        case startDate = "start_date"
        case expiryDate = "expiry_date"
        case id
        case userID = "user_id"
        case nextRenewalDate = "next_renewal_date"
        case renewalDate = "renewal_date"
        case method
        case accessCodeID = "access_code_id"
        case defaultID = "default_id"
        case planID = "plan_id"
        case enableMonthlySub = "enable_monthly_sub"
        case renewal
        case paypalUserID = "paypal_user_id"
        case status
        case subscriptionType = "subscription_type"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}
