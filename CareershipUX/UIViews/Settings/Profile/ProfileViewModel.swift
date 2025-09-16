//
//  ProfileViewModel.swift
//  CareershipUX
//
//  Created by Apple on 18/09/2022.
//

import Foundation
import Combine
import SwiftUI
import Alamofire
import SwiftyJSON

extension UserProfileScreen{
    
        
        @MainActor class pViewModel: ObservableObject {
            @AppStorage ("auth_token") var auth_token = ""
            
            private var cancellables = Set<AnyCancellable>()
            @Published var currentUser = userProfielModel.init(status: "", statusCode: 0, message: "", data: nil, error: nil, userInterestTags: nil)
            @Published var showProgress = false
            @Published var showAlert = false
            @Published var alertTxt = ""
            @Published var hasData = false
            @Published var isActiveForCourseDetail = false
            @Published var slectedArray = [interestObj]()
           
            @Published var name = ""
            @Published var email = ""
            @Published var phNumber = ""
            
          //  @AppStorage("homeScreen") var isHomeViewActive:Bool = false
          //  @AppStorage("auth_token") var appAuthToken = ""
            @AppStorage("user_info") var appStorageUserInfo = Data()
            
            func imgToJson(imgToConvert:UIImage)->Data
            {
                let jpegData = imgToConvert.jpegData(compressionQuality: 0.2)!
                return jpegData
            }
            
            @Published var isActiveForCatList = false
            
            func uploadImg(img:UIImage){
                
               showProgress = true
                 
                let boundary = UUID().uuidString
                var result:(message:String, list:[[String: Any]],isSuccess:Bool) = (message: "Fail", list:[],isSuccess : false)
                let headers: HTTPHeaders
                
                headers = [
                "Content-Type":"multipart/form-data; boundary=\(boundary)","authentication":self.auth_token
                          ]
                
                    AF.upload(multipartFormData: { (multipartFormData) in
                                            
                    multipartFormData.append(self.imgToJson(imgToConvert:img), withName: "image",fileName: "file.jpg", mimeType: "image/jpg")
                        
                    }, to: URL.init(string: Endpoint.baseUrl.rawValue+Endpoint.updateProifle.rawValue)!, usingThreshold: UInt64.init(), method: .put, headers: headers).response{ response in
                        self.showProgress = false
                         if((response.error == nil))
                        {
                             do
                             {
                                 if let jsonData = response.data
                                 {
                                     let parsedData = try JSONSerialization.jsonObject(with: jsonData) as! Dictionary<String, AnyObject>
                                     let status = parsedData["status"] as? NSInteger ?? 0
                                     let msg = parsedData["message"] as? String ?? ""
                                     
                                     print("parsedData=", parsedData)
                                     
                                     if((parsedData["statusCode"] as? Int ?? 0)==200) {
                                  
                                         self.getPlaylistItem(parSearch: "")
                                       
                                         
                                         // self.getProfile()
                                        
                                     }else if (status==401)
                                     {
                            //                                         let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
                            //                                         let initialViewController = mainStoryboard.instantiateViewController(withIdentifier: "navHome") as! UINavigationController
                            //                                         UIApplication.shared.keyWindow?.rootViewController = initialViewController
                            //                                         UserDefaults.standard.set("false",forKey: UserDefaultsKeys.isUserLoggedIn.rawValue)
                                     }
                                     else {
                                         self.showAlert = true
                                         self.alertTxt = parsedData["message"] as? String ?? ""
                                     }
                                     
                                 }
                                 
                             } catch {
                                 self.showAlert = true
                                 self.alertTxt = "Error"
                             }
                         }
                         else {
                             print("Resonse.error",response.error?.localizedDescription as Any)
                             self.showAlert = true
                             self.alertTxt = response.error!.localizedDescription
                           
                         }
                     }
                 }
            
            
            
            
            
            func getPlaylistItem(parSearch:String)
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
              
                guard let modelData = try? JSONEncoder().encode((valModel.data ?? User()) as User) else {return}
                self?.appStorageUserInfo = modelData
                
                self!.currentUser = valModel
                
                self!.hasData = true
                
                self!.name = valModel.data?.full_name ?? ""
                
                self!.email = valModel.data?.email ?? ""
                
                self!.phNumber = valModel.data?.phone ?? ""
                
            }
            .store(in: &cancellables)
            }
            
            func updateProfile(parSearch:[String:String])
            {
                
                showProgress = true
                NetworkManager.shared.putDataWithAuth(endpoint: .updateProifle,params: convertModelToData(val: parSearch)!, type: userProfielModel.self)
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
              //  guard let modelData = try? JSONEncoder().encode(valModel) else {return}
               
                
                self?.getPlaylistItem(parSearch: "")
            }
            .store(in: &cancellables)
            }
            
        }
    }


struct userProfielModel:Encodable,Decodable,Hashable
{
        let status: String?
        let statusCode: Int?
        let message: String?
        var data: User?
        let error: JSONNull?
        let userInterestTags: [intrstTagSelected]?
}

struct intrstTagSelected:Encodable,Decodable,Hashable{
    
    let id:Int?
    let user_id:Int?
    let interest_tag_id:Int?
    let created_at:String?
    let updated_at:String?
    let interest_tag:interestObj?
}





class NetworkManagerFIleUpload: NSObject {
    
    static let shared = NetworkManagerFIleUpload()
    
    private override init() {}
    
    func uploadFileImage () async throws -> (Data, URLResponse) {
    
            let name:     String = "image"
            let fileName: String = UIImage(named: "icon_comic1").debugDescription
            
           
            let imageData = UIImage(named: "icon_comic1")?.pngData()
           
            
            let uploadApiUrl: URL? = URL(string: Endpoint.baseUrl.rawValue+Endpoint.updateProifle.rawValue)
        
            // Generate a unique boundary string using a UUID.
            let uniqueBoundary = UUID().uuidString

            var bodyData = Data()
            
            // Add the multipart/form-data raw http body data.
            bodyData.append("\r\n--\(uniqueBoundary)\r\n".data(using: .utf8)!)
            bodyData.append("Content-Disposition: form-data; name=\"\(name)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
            bodyData.append("Content-Type: application/file\r\n\r\n".data(using: .utf8)!)
            
            // Add the zip file data to the raw http body data.
            bodyData.append(imageData!)
    
            // End the multipart/form-data raw http body data.
            bodyData.append("\r\n--\(uniqueBoundary)--\r\n".data(using: .utf8)!)
            
            let urlSessionConfiguration = URLSessionConfiguration.default
            
            let urlSession
                = URLSession(
                    configuration: urlSessionConfiguration,
                    delegate: self,
                    delegateQueue: nil)
            
            var urlRequest = URLRequest(url: uploadApiUrl!)
            
            // Set Content-Type Header to multipart/form-data with the unique boundary.
            urlRequest.setValue("multipart/form-data; boundary=\(uniqueBoundary)", forHTTPHeaderField: "Content-Type")
            
            urlRequest.httpMethod = "PUT"
            
            let (data, urlResponse) = try await urlSession.upload(
                for: urlRequest,
                from: bodyData,
                delegate: nil
            )

            return (data, urlResponse)
    }
}

extension NetworkManagerFIleUpload: URLSessionTaskDelegate {
    
    func urlSession(
        _ session: URLSession,
        task: URLSessionTask,
        didSendBodyData bytesSent: Int64,
        totalBytesSent: Int64,
        totalBytesExpectedToSend: Int64) {
        
        print("fractionCompleted  : \(Int(Float(totalBytesSent) / Float(totalBytesExpectedToSend) * 100))")
            
    }
    
}
