//
//  OnboardingViewModel.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 16/09/2023.
//

import Combine
import SwiftUI

class OnboardingViewModel: ObservableObject {
    @AppStorage("IsLoggedIn") var isLoggedIn:Bool = false
}
