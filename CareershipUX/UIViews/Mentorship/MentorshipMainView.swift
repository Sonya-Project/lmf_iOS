//
//  MentorshipMainView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 10/11/2023.
//

import SwiftUI
import Combine

struct MentorshipMainView: View {
    
    @StateObject var viewModel = MentorshipMainViewModel()
    @EnvironmentObject var profile: TabBarViewModel
   
    var body: some View {
        ZStack {
            NavigationLink("", destination: SubscriptionPlanView2(), isActive: $viewModel.isMenteeShouldSubscribed)
            ThemeColor.background
                .ignoresSafeArea()
           
            switch viewModel.userCurrentState {
            case .freshUser:
                GetStartedMentorMenteeView()
                    .environmentObject(profile)
            case .undefined:
                Text("Unfortunately something went wrong.Please login again or contact support for help.")
                    .font(.custom(CustomFontInter.Medium, size: 16))
                    .multilineTextAlignment(.center)
                case .isRequestForm:
                    VStack(spacing: 0) {
                        Text("Your request for mentorship has been sent to admin for approval.")
                            .font(.custom(CustomFontInter.Medium, size: 16))
                            .multilineTextAlignment(.center)
                    }
                case .isMentor:
                    if viewModel.mentorMenteeModel?.menteeRequestId != nil {
                        MentorshipView(isStatusApproved: true)
                            .environmentObject(profile)
                    } else {
                        MentorshipView(isStatusApproved: false)
                            .environmentObject(profile)
                    }
                case .isMentee:
                            MenteeView(isStatusApproved: false)
                                .environmentObject(profile)
                case .isUser:
                    GetStartedMentorMenteeView()
                        .environmentObject(profile)
                case .none:
                    Spacer()
            case .isMenteeUnsubscribed:
                MenteeView(isStatusApproved: false)
                    .environmentObject(profile)
            }
            
            
     
//            if viewModel.isRequestForm {
//                if viewModel.isMentor {
//                    if viewModel.mentorMenteeModel?.menteeRequestId != nil {
//                        MentorshipView(isStatusApproved: true)
//                            .environmentObject(profile)
//                    } else {
//                        MentorshipView(isStatusApproved: false)
//                            .environmentObject(profile)
//                    }
//                } else if viewModel.isMentee {
//                    if viewModel.subscriptionStatus {
//                        if viewModel.mentorMenteeModel?.mentorRequestId != nil {
//                            MenteeView(isStatusApproved: true)
//                                .environmentObject(profile)
//                        } else {
//                            MenteeView(isStatusApproved: false)
//                                .environmentObject(profile)
//                        }
//                    }
//                } else {
//                    VStack(spacing: 0) {
//                        Text("Your request for mentorship has been sent to admin for approval.")
//                            .font(.custom(CustomFontInter.Medium, size: 16))
//                            .multilineTextAlignment(.center)
//                    }
//                }
//            } else {
//                //TODO: Update Logic
//                GetStartedMentorMenteeView()
//                    .environmentObject(profile)
//            }
        }
        .onAppear {
                viewModel.getStatusOfUser()
        }
        .overlay {
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert(isPresented: $viewModel.isFailed) {
            Alert(
                title: Text("Error"),
                message: Text("\(viewModel.errorMessage)")
            )
        }
    }
}

extension MentorshipMainView {
    var userCurrentState: Published<MentorshipMainViewModel.UserTypeState>.Publisher {
         self.viewModel.$userCurrentState
    }
}

#Preview {
    MentorshipMainView()
}
var didUserShownForSubscription = false
