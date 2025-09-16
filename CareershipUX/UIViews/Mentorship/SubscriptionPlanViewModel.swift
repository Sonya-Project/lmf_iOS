//
//  SubscriptionPlanViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/11/2023.
//

import Foundation
import Combine

class SubscriptionPlanViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    @Published var subscriptionPlan: [SubscriptionPlan] = []
    @Published var payPalURL: String = ""
    @Published var isPayPalURLGet: Bool = false
    @Published var isSubscribed: Bool = false
    @Published var isSubscriptionCompleted: Bool = false
    @Published var subscriptionPlanfinal: LinkPP = .init(href: "", rel: "", method: "")
    func getSubscriptionPackages(){
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getmySubsciption, params: "", type: SubscriptionStatus.self)
            .sink { completion in
                self.isLoading = false
                switch completion {
                case .failure(let err as ResponseError):
                    if err.statusCode == 404 {
                        self.getSubscriptionPlan()
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    } else {
                        self.isFailed = true
                        self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    }
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
            receiveValue: { [weak self] model in
//                let valModel = modelValue as SubscriptionStatus
//                
//             //   self!.currentValue = valModel.data ?? [SubscriptionPlan]()
//                
//              
//                if valModel.data?.subscriptionType=="deactivate"
//                {
//                    self?.getSubscriptionPlan(par: ["":""])
//                }
//                else
//                if valModel.data?.subscriptionType=="trail"
//                {
//                    self?.getSubscriptionPlan(par: ["":""])
//                }
//                else
//                if valModel.data?.status=="activate"
//                {
//                    self!.subTrue = true
//                    self!.subMethod = valModel.data?.method ?? ""
//                }
//                else
//                {
//                    self?.getSubscriptionPlan(par: ["":""])
//                }
                if model.statusCode ?? 0 == 200 {
                    if model.data?.subscriptionType == "deactivate" {
                        self?.getSubscriptionPlan()
                    } else if model.data?.subscriptionType == "trail" {
                        self?.getSubscriptionPlan()
                    } else if model.data?.status == "activate" {
                        self?.isSubscribed = true
                    } else {
                        self?.getSubscriptionPlan()
                    }
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
               
            }
            .store(in: &cancellables)
    }
    
    func getSubscriptionPlan() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getSubscriptionPlan, params: "", type: SubscriptionPlanModel.self)
            .sink { completion in
                self.isLoading = false
                switch completion {
                case .failure(let err as ResponseError):
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
            receiveValue: { [weak self] model in
                if model.statusCode ?? 0 == 200 {
                    self?.subscriptionPlan = model.data ?? []
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
        }
    
    
    func createSubscription(id: String) {
        isLoading = true
        NetworkManager.shared.postDataWithAuth(endpoint: .createSubscriptionPlan, params:convertModelToData(val:createSubscriptionP.init(paypal_plan_id: id)) ?? Data(), type: SubscriptionPaypalModel.self)
                .sink { completion in
                    self.isLoading = false
                    switch completion {
                    case .failure(let err as ResponseError):
                        self.isFailed = true
                        self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                        print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    case .finished:
                        self.isLoading = false
                    case .failure(let eror):
                        self.isFailed = true
                        self.errorMessage = "Error:\(eror.localizedDescription)"
                        print("Error:\(eror.localizedDescription)")
                    }
                }
                receiveValue: { [weak self] model in
                    if model.statusCode ?? 0 == 200 {
                        let data = model.data
                        self?.subscriptionPlanfinal = data?.links.first(where: { $0.rel ?? "" == "approve"
                        }) ?? .init(href: "", rel: "", method: "")
                        self?.isPayPalURLGet = true
                        self?.payPalURL = data?.links.first?.href ?? ""
                    } else {
                        self?.isFailed = true
                        self?.errorMessage = "Error:\(model.message ?? "")"
                    }
                }
                .store(in: &cancellables)
    }
    
    func subscribedWithAccesCode(_ code: String){
        isLoading = true
        NetworkManager.shared.postDataWithAuth(endpoint: .useAccessCode, params:convertModelToData(val:useAccesMod.init(code: code)) ?? Data(), type: interestObjRec.self)
            .sink { completion in
                self.isLoading = false
                switch completion {
                case .failure(let err as ResponseError):
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
        
        receiveValue: { [weak self] model in
            if model.statusCode ?? 0 == 200 {
                self?.isSubscriptionCompleted = true
            } else {
                self?.isFailed = true
                self?.errorMessage = "Error:\(model.message ?? "")"
            }
        }
        .store(in: &cancellables)
        
    }
    
    func getFreeTrail() {
        isLoading = true
        NetworkManager.shared.postDataWithAuth(endpoint: .freeTrail, type: interestObjRec.self)
            .receive(on: RunLoop.main)
            .sink { completion in
                self.isLoading = false
                switch completion {
                case .failure(let err as ResponseError):
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                }
            }
        
        receiveValue: { [weak self] model in
            if model.statusCode ?? 0 == 200 {
                self?.isSubscriptionCompleted = true
            } else {
                self?.isFailed = true
                self?.errorMessage = "Error:\(model.message ?? "")"
            }
        }
        .store(in: &cancellables)
    }
    
}
