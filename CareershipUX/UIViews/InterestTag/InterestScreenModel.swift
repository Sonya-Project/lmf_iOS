//
//  InterestScreenModel.swift
//  CareershipUX
//
//  Created by Apple on 17/08/2022.
//


import Foundation
import SwiftUI
import Combine
extension InterestScreen {
    
 @MainActor class interestViewModel: ObservableObject {

     private var cancellables = Set<AnyCancellable>()
     @Published var showProgress = false
     @Published var showAlert = false
     @Published var alertTxt = ""
     @AppStorage("homeScreen") var isHomeViewActive:Bool = false
    
     @Published var currentValue = [interestObj]()
     //    @Published var showProgress = false
//    @Published var showAlert = false
//    @Published var alertTxt = ""
     @Published var hasData = false
//    @Published var isActiveForForgot = false
     @Published var isActiveForVerification = false
//    @AppStorage("homeScreen") var isHomeViewActive:Bool = false
     @AppStorage("auth_token") var appAuthToken = ""
     @AppStorage("user_info") var appStorageUserInfo = Data()
     
     
     func postInterestTag(par:[String]){
         
         
         NetworkManager.shared.postDataWithAuth(endpoint: .addInterestTg, params:convertModelToData(val:postInterestTags.init(interest_tag_ids: par)) ?? Data(), type: interestObjRec.self)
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
                 self!.isHomeViewActive = true
                 //self!.isActiveForVerification = true
 //                guard let modelData = try? JSONEncoder().encode(valModel) else { return }
 //                self?.appStorageUserInfo = modelData
 //                self?.appAuthToken = valModel.data?.authentication ?? ""
         
 //                self!.currentValue = valModel
                
             }
             .store(in: &cancellables)
     
         
     }
     
     func getSelectedIntrt(parSearch:String)
     {
         self.hasData = false
         showProgress = true
         NetworkManager.shared.getDataWithAuth(endpoint: .getPRofile,params: parSearch, type: userProfielModel.self)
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
         
         let valModel = modelValue as userProfielModel
       
//         guard let modelData = try? JSONEncoder().encode((valModel.data ?? User()) as User) else {return}
//         self?.appStorageUserInfo = modelData
//
//         self!.currentUser = valModel
//
//         self!.hasData = true
//
//         self!.name = valModel.data?.full_name ?? ""
//
//         self!.email = valModel.data?.email ?? ""
//
//         self!.phNumber = valModel.data?.phone ?? ""
         
     }
     .store(in: &cancellables)
     }
     
     
    func getInterestData(par:[String:String]) {
        
        showProgress = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getInterestTg, params: "", type: interestData.self)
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
              
                let valModel = modelValue as interestData
                
                self!.currentValue = valModel.data?.interestTags ?? [interestObj]()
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

// MARK: - HomeList
struct interestData: Encodable,Decodable,Hashable {
    
    let status: String?
    let statusCode: Int?
    let message: String?
    let data: linkModelInterest?
    let error: JSONNull?
    
}

struct linkModelInterest:Encodable,Decodable,Hashable {
    let interestTags:[interestObj]?
}


struct interestObj:Encodable,Decodable,Hashable {
    var id:Int?
    var name:String?
    var image:String?
    var status:String?
    var admin_id:Int?
    var created_at:String?
    var updated_at:String?
    var isSelected:Bool?
}

struct interestObjRec:Encodable,Decodable,Hashable {
    var statusCode:Int?
  
    var message:String?
    var status:String?
    var data:DataOb?
    var error:String?
}

struct DataOb:Encodable,Decodable,Hashable
{
   
    var added:String?
 
}


struct postInterestTags:Encodable,Decodable,Hashable
{
    var interest_tag_ids:[String]
}

