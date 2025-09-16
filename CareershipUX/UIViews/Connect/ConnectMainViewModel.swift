//
//  ConnectMainViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 03/10/2023.
//

import Foundation
import Combine
import CoreLocation

class ConnectMainViewModel: NSObject ,ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    @Published var isLoading: Bool = false
    @Published var isConnectedUserLoaded: Bool = false
    @Published var isFailed: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var connectUsers: [ConnectUser] = []
    @Published var pagination: Pagination?
    @Published var connectedUsers: [ConnectedUserModel] = []
    @Published var xOffsets:[Int:CGFloat] = [:]
    @Published var location: CLLocation?
    @Published var lat: Double = 0.0
    @Published var lon: Double = 0.0
    
    private var locationManager: CLLocationManager = CLLocationManager()
    
    func getConnets(latitude: Double,longitude: Double) {
        self.lat = latitude
        self.lon = longitude
        var page: Int = 1
        if let currentPage = self.pagination?.page,currentPage == 1 {
            page = (self.pagination?.page ?? 1) + 1
        }
        
        let parameter: [String: String] = ["latitude":String(latitude),
                                           "longitude":String(longitude),
                                           "page":"\(page)"]
        //isLoading = true
        NetworkManager.shared.getDataWithQuery(endpoint: .connectUsers, parameters: parameter, type: InterestBaseConnectModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
                self.isConnectedUserLoaded = true
            case .failure(let error):
                self.isConnectedUserLoaded = true
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.pagination = model.data?.pagination
                if self.pagination?.page != 1 {
                    self.connectUsers.append(contentsOf: model.data?.interestBaseUsers ?? [])
                    for item in model.data?.interestBaseUsers ?? [] {
                        self.xOffsets[item.userId ?? 0] = 0.0
                    }
                } else {
                    self.connectUsers = model.data?.interestBaseUsers ?? []
                    for item in self.connectUsers {
                        self.xOffsets[item.userId ?? 0] = 0.0
                    }
                }
                
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func addLocation(latitude: Double,longitude: Double) {
        let requestModel = AddLocationRequestModel(latitude: latitude, longitude: longitude)
        NetworkManager.shared.postDataWithAuth(endpoint: .addLocation, params: convertModelToData(val: requestModel) ??  Data(), type: AddLocationResponseModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                break
            case .failure(let error):
                print(error)
                print(error.localizedDescription)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
            } else {
                print(model.error)
            }
        }
        .store(in: &cancellables)
        
    }
    
    func removeConnect() {
        guard self.connectUsers.count > 0 else {return}
        self.connectUsers.removeLast()
    }
    
    func removeOffset(key: Int) {
        guard !self.xOffsets.isEmpty else {return}
        self.xOffsets.removeValue(forKey: key)
    }
    
    func connectUser(id: Int) {
        let requestModel = SendConnectRequest(userID: id)
        NetworkManager.shared.postDataWithAuth(endpoint: .sendConnectRequest, params: convertModelToData(val: requestModel) ??  Data(), type: InterestBaseConnectModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
        
    }
    
    func getConnectedAllConnections() {
        isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getAllConnectedUsers, params: nil, type: AllConnectedUsersModel.self)
            .receive(on: RunLoop.main)
            .sink { completion in
            switch completion {
            case .finished:
                self.isLoading = false
            case .failure(let error):
                self.isLoading = false
                self.isFailed = true
                self.errorMessage = error.localizedDescription
                print(error)
            }
        } receiveValue: { model in
            if (model.statusCode ?? 0) == 200 {
                self.connectedUsers = model.data?.data ?? []
            } else {
                self.isFailed = true
                self.errorMessage = model.message ?? ""
            }
        }
        .store(in: &cancellables)
    }
    
    func startGettingUserLocation() {
        if locationManager.authorizationStatus == .authorizedAlways {
            print("authorizedAlways")
        } else if locationManager.authorizationStatus == .denied {
            print("denied")
            getConnets(latitude: 0.0,longitude: 0.0)
        } else if locationManager.authorizationStatus == .notDetermined {
            print("notDetermined")
        } else if locationManager.authorizationStatus == .restricted {
            print("restricted")
        } else if locationManager.authorizationStatus == .authorizedWhenInUse{
            print("authorizedWhenInUse")
        }
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyNearestTenMeters
        locationManager.requestWhenInUseAuthorization()
    }
    
}

extension ConnectMainViewModel: CLLocationManagerDelegate {
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        if let location = locations.last {
            locationManager.stopUpdatingLocation()
            self.location = location
            let lat = location.coordinate.latitude
            let long = location.coordinate.longitude
            getConnets(latitude: lat,longitude: long)
            addLocation(latitude: lat, longitude: long)
        }
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedAlways:
            manager.requestAlwaysAuthorization()
            manager.startUpdatingLocation()
        case .authorizedWhenInUse:
            manager.requestWhenInUseAuthorization()
            manager.startUpdatingLocation()
        case .denied:
            getConnets(latitude: 0.0,longitude: 0.0)
        default:
            getConnets(latitude: 0.0,longitude: 0.0)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        getConnets(latitude: 0.0,longitude: 0.0)
    }
}

struct AddLocationRequestModel: Codable {
    var latitude: Double
    var longitude: Double
}

struct AddLocationResponseModel: Codable {
    var statusCode: Int?
    var status: String?
    var message: String?
    var error: String?
}

struct InterestBaseConnectModel:Codable {
    var statusCode: Int?
    var data: InterestBaseConnectDataModel?
    var status: String?
    var message: String?
    var error: String?
}

struct InterestBaseConnectDataModel: Codable {
    var interestBaseUsers: [ConnectUser]?
    var pagination: Pagination?
}

struct ConnectUser: Codable,Hashable, Identifiable {
    var id = UUID()
    var userId: Int?
    var fullName: String?
    var image: String?
    var nationality: String?
    var currentlyDo: String?
    var interestTags: String?
    
    var tags: [String] {
        return interestTags?.components(separatedBy: ",") ?? []
    }
    
    enum CodingKeys: String, CodingKey {
        case userId  = "user_id"
        case fullName  = "full_name"
        case image  = "image"
        case nationality  = "nationality"
        case currentlyDo  = "currently_do"
        case interestTags  = "interestTags"
    }
}


struct AllConnectedUsersModel:Codable {
    var statusCode: Int?
    var data: ConnectedUserDataResponseModel?
    var status: String?
    var message: String?
    var error: String?
}

struct ConnectedUserDataResponseModel: Codable {
    var data: [ConnectedUserModel]?
    var pagination: Pagination?
}

struct ConnectedUserModel: Codable,Identifiable,Hashable {
    var id: Int?
    var connectedUsers: ConnectedUserResponseModel?
}

struct ConnectedUserResponseModel: Codable,Identifiable,Hashable {
    var id: Int?
    var full_name: String?
    var currently_do: String?
    var image: String?
}

struct SendConnectRequest: Codable {
    var userID: Int?
    
    enum CodingKeys: String,CodingKey {
        case userID = "to_user_id"
    }
}

struct DeleteId: Codable {
    var ids: String
    
    enum CodingKeys: String,CodingKey {
       case ids
    }
}
