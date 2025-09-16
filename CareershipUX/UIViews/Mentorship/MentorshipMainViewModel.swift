//
//  MentorshipMainViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/11/2023.
//

import Foundation
import Combine
import SwiftUI

class MentorshipMainViewModel: ObservableObject {
    
    private var cancellables = Set<AnyCancellable>()
    
    @Published var isLoading: Bool = false
    @Published var isFailed: Bool = false
    @Published var isUserNotVerified: Bool = false
    @Published var errorMessage: String = ""
    @Published var isRequestForm: Bool = false
    @Published var isMentor: Bool = false
    @Published var isMentee: Bool = false
    @Published var isUser: Bool = false
    @Published var subscriptionType: String = ""
    @Published var subscriptionStatus: Bool = false
    @Published var isMenteeShouldSubscribed: Bool = false
    @Published var mentorMenteeModel: UserMenting?
  
    @Published var userCurrentState: UserTypeState = .isUser
    
    func getStatusOfUser() {
        self.isLoading = true
        NetworkManager.shared.getDataWithAuth(endpoint: .getUserStatus, params: "", type:MentorStatusModel.self)
            .sink { completion in
                switch completion {
                case .failure(let err as ResponseError):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "StatusCode: \(err.statusCode ?? 0) Description:\(err.errorMsg ?? "")"
                    print("Err StatusCode:\(err.statusCode) Msg:\(err.errorMsg)")
                    self.userCurrentState = .none
                case .finished:
                    self.isLoading = false
                case .failure(let eror):
                    self.isLoading = false
                    self.isFailed = true
                    self.errorMessage = "Error:\(eror.localizedDescription)"
                    print("Error:\(eror.localizedDescription)")
                    self.userCurrentState = .none
                }
            }
            receiveValue: { [weak self] model in
                if (model.statusCode ?? 0) == 200 {
                    self?.mentorMenteeModel = model.data?.user
                    self?.calculateCurrentState(withMenting:model.data?.user)
//                    if (model.data?.user?.isRequestedForm ?? "") == "yes" {
//                        self?.isRequestForm = true
//                        if (model.data?.user?.role ?? "") == "mentor" {
//                            self?.userCurrentState = .isMentor
//                        } else if (model.data?.user?.role ?? "") == "mentee" {
//                            self?.userCurrentState = .isMentee
//                            self?.subscriptionType = model.data?.user?.subscriptionType ?? ""
//                            self?.subscriptionStatus = model.data?.user?.subscriptionStatus ?? false
//                            if (self?.subscriptionStatus ?? false) == true {
//                                self?.isMenteeShouldSubscribed = false
//                            } else {
//                                self?.isMenteeShouldSubscribed = true
//                            }
//                        } else {
//                            
//                            self?.userCurrentState = .isUser
//                        }
//                    } else {
//                        self?.isRequestForm = false
//                        self?.userCurrentState = .isRequestForm
//                    }
//                    
                } else {
                    self?.isFailed = true
                    self?.errorMessage = "Error:\(model.message ?? "")"
                }
            }
            .store(in: &cancellables)
    }
    
    func calculateCurrentState(withMenting model:UserMenting?) {
        
        guard let model else { self.userCurrentState = .undefined; return }
        
        
        if (model.role == "mentee") {
            self.userCurrentState = (model.subscriptionStatus == true) ? .isMentee : .isMenteeUnsubscribed
            isMenteeShouldSubscribed = !(model.subscriptionStatus == true)
            if isMenteeShouldSubscribed == true {
                didUserShownForSubscription = true
            }
        } else
        if (model.role == "mentor") {
            self.userCurrentState = .isMentor
        }
        else
        if model.isRequestedForm == "yes" {
            self.userCurrentState = .isRequestForm
        } else
        if model.isRequestedForm == "no" || model.isRequestedForm == nil {
            self.userCurrentState = .freshUser
        }
        
       
    }
    
    enum UserTypeState: Observable {
        case isRequestForm
        case isMentor
        case isMenteeUnsubscribed
        case isMentee
        case isUser
        case none
        case freshUser
        case undefined
    }
}

// For mentee request
/// NOtes Stage One When There is no request:
/** user =     {
isRequestedForm = no;
menteeRequestId = "<null>";
menteeRequestStatus = "<null>";
mentorRequestId = "<null>";
mentorRequestStatus = "<null>";
role = "<null>";
subscriptionStatus = 0;
subscriptionType = "<null>";
};
 
Step 2: when user submit the form and is not yet approved from the cms
 user =     {
     isRequestedForm = yes;
     menteeRequestId = "<null>";
     menteeRequestStatus = "<null>";
     mentorRequestId = "<null>";
     mentorRequestStatus = "<null>";
     role = "<null>";
     subscriptionStatus = 0;
     subscriptionType = "<null>";
 };
 
 step 3: when user submit the form and is  approved from the cms but is not a paid user so it wil ltkae it to the screen where paymnet or access code need to be added.
 user =     {
     isRequestedForm = yes;
     menteeRequestId = "<null>";
     menteeRequestStatus = "<null>";
     mentorRequestId = "<null>";
     mentorRequestStatus = "<null>";
     role = mentee;
     subscriptionStatus = 0;
     subscriptionType = normal;
 };
 
 step 4: when user submit the form and is  approved from the cms but is not a paid user so it wil ltkae it to the screen where paymnet or access code need to be added.
 user =     {
     isRequestedForm = yes;
     menteeRequestId = "<null>";
     menteeRequestStatus = "<null>";
     mentorRequestId = "<null>";
     mentorRequestStatus = "<null>";
     role = mentee;
     subscriptionStatus = 1;
     subscriptionType = normal;
 };
*/

