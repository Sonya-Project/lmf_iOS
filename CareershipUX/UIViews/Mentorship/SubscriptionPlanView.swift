//
//  SubscriptionPlanView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 01/11/2023.
//

import SwiftUI

struct SubscriptionPlanView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var yearlyPlan: Bool = true
    @State private var quarterlyPlan: Bool = false
    @State private var freePlan: Bool = false
    @State private var isAccessCode: Bool = false
    @State private var continueWithFree: Bool = false
    @State private var accessCode: String = ""
    @State private var subscriptionOption: Int = -1
    
    @StateObject var viewModel: SubscriptionPlanViewModel = SubscriptionPlanViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            NavigationLink(
                destination:  PayPalWKWebView2(url: viewModel.subscriptionPlanfinal, currentState: $viewModel.isPayPalURLGet),
                     isActive: $viewModel.isPayPalURLGet
                 ) {
                     EmptyView() // Hidden NavigationLink
                 }
            //NavigationLink("",destination:PayPalWKWebView(url: self.viewModel.payPalURL, currentState: .constant(false)),isActive: $viewModel.isPayPalURLGet)
            
            VStack(spacing: 20) {
                topView
                if viewModel.isSubscribed {
                    Text("You are a subscribed User")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,24)
                    Spacer()
                } else {
                    Text("Choose your \nSubscription Plan")
                        .font(.custom(CustomFontInter.Bold, size: 30))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    
                    VStack(spacing: 20) {
                        ForEach(0..<self.viewModel.subscriptionPlan.count,id:\.self) { index in
                            Button {
                                subscriptionOption = index
                                isAccessCode = false
                                continueWithFree = false
                                accessCode = ""
                            } label: {
                                HStack {
                                    Text(self.viewModel.subscriptionPlan[index].name ?? "")
                                        .font(.custom(CustomFontInter.Bold, size: 14))
                                    Spacer()
                                    Text("£ \(self.viewModel.subscriptionPlan[index].value ?? 0)")
                                        .font(.custom(CustomFontInter.Bold, size: 16))
                                }
                                .foregroundColor(subscriptionOption == index ? .white : .black)
                                .padding(.horizontal,30)
                                .padding(.vertical,15)
                                .background(subscriptionOption == index ? ThemeColor.blue : .white)
                                .overlay {
                                    Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                                }
                                .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(.top,50)
                    HStack {
                        Text("Or subscribe with")
                            .font(.custom(CustomFontInter.Bold, size: 14))
                        Spacer()
                    }
                    VStack(spacing: 20) {
                        Button {
                            subscriptionOption = -1
                            continueWithFree = false
                            isAccessCode.toggle()
                        } label: {
                            HStack {
                                Text("Access Code")
                                    .font(.custom(CustomFontInter.Bold, size: 14))
                                Spacer()
                            }
                            .foregroundColor(isAccessCode ? .white : .black)
                            .padding(.horizontal,30)
                            .padding(.vertical,15)
                            .background(isAccessCode ? ThemeColor.blue : .white)
                            .overlay {
                                Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                            }
                            .clipShape(Capsule())
                        }
                        
                        if isAccessCode {
                            HStack(spacing: 8) {
                                TextField("Enter access code", text: $accessCode)
                                    .autocorrectionDisabled()
                                    .textInputAutocapitalization(.never)
                                    .font(.custom(CustomFontInter.Medium, size: 15))
                                    .frame(maxWidth: .infinity,alignment: .leading)
                            }
                            .padding(.horizontal,30)
                            .padding(.vertical,14)
                            .background(
                                Capsule()
                                    .fill(.white)
                                    .background(Capsule()
                                        .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26))))
                            )
                        }
                        Button {
                            subscriptionOption = -1
                            isAccessCode = false
                            accessCode = ""
                            continueWithFree.toggle()
                        } label: {
                            HStack {
                                Text("Or continue with free trial")
                                    .font(.custom(CustomFontInter.Bold, size: 14))
                                Spacer()
                            }
                            .foregroundColor(continueWithFree ? .white : .black)
                            .padding(.horizontal,30)
                            .padding(.vertical,15)
                            .background(continueWithFree ? ThemeColor.blue : .white)
                            .overlay {
                                Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                            }
                            .clipShape(Capsule())
                        }
                    }
                    
                    Spacer()
                    
                    Button {
                        if self.subscriptionOption != -1 {
                            viewModel.createSubscription(id: self.viewModel.subscriptionPlan[self.subscriptionOption].paypalPlanID?.description ?? "")
                        } else if isAccessCode {
                            viewModel.subscribedWithAccesCode(self.accessCode)
                        } else if continueWithFree {
                            viewModel.getFreeTrail()
                        }
                    } label: {
                        Text("Purchase")
                    }
                    .buttonStyle(PrimaryButton())
                    .padding(.bottom,16)
                }
            }
            .padding(.horizontal,24)
            .navigationBarBackButtonHidden()
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .overlay{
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
        .task {
            viewModel.getSubscriptionPackages()
        }
        .onReceive(viewModel.$isSubscriptionCompleted){ success in
            if success {
                NavigationUtil.popToRootView()
                dismiss()
            }
        }
        .navigationBarBackButtonHidden()
    }
    
    var topView: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            }
            Spacer()
        }
    }
}

struct SubscriptionPlanView2: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State private var yearlyPlan: Bool = true
    @State private var quarterlyPlan: Bool = false
    @State private var freePlan: Bool = false
    @State private var isAccessCode: Bool = false
    @State private var continueWithFree: Bool = false
    @State private var accessCode: String = ""
    @State private var subscriptionOption: Int = -1
    
    @StateObject var viewModel: SubscriptionPlanViewModel = SubscriptionPlanViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            NavigationLink(
                destination:  PayPalWKWebView2(url: viewModel.subscriptionPlanfinal, currentState: $viewModel.isPayPalURLGet),
                     isActive: $viewModel.isPayPalURLGet
                 ) {
                     EmptyView() // Hidden NavigationLink
                 }
            //NavigationLink("",destination:PayPalWKWebView(url: self.viewModel.payPalURL, currentState: .constant(false)),isActive: $viewModel.isPayPalURLGet)
            
            VStack(spacing: 20) {
                topView
                if viewModel.isSubscribed {
                    Text("You are a subscribed User")
                        .font(.custom(CustomFontInter.Bold, size: 16))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,24)
                    Spacer()
                } else {
                    Text("Choose your \nSubscription Plan")
                        .font(.custom(CustomFontInter.Bold, size: 30))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    
                    VStack(spacing: 20) {
                        ForEach(0..<self.viewModel.subscriptionPlan.count,id:\.self) { index in
                            Button {
                                subscriptionOption = index
                                isAccessCode = false
                                continueWithFree = false
                                accessCode = ""
                            } label: {
                                HStack {
                                    Text(self.viewModel.subscriptionPlan[index].name ?? "")
                                        .font(.custom(CustomFontInter.Bold, size: 14))
                                    Spacer()
                                    Text("£ \(self.viewModel.subscriptionPlan[index].value ?? 0)")
                                        .font(.custom(CustomFontInter.Bold, size: 16))
                                }
                                .foregroundColor(subscriptionOption == index ? .white : .black)
                                .padding(.horizontal,30)
                                .padding(.vertical,15)
                                .background(subscriptionOption == index ? ThemeColor.blue : .white)
                                .overlay {
                                    Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                                }
                                .clipShape(Capsule())
                            }
                        }
                    }
                    .padding(.top,50)
                    HStack {
                        Text("Or subscribe with")
                            .font(.custom(CustomFontInter.Bold, size: 14))
                        Spacer()
                    }
                    VStack(spacing: 20) {
                        Button {
                            subscriptionOption = -1
                            continueWithFree = false
                            isAccessCode.toggle()
                        } label: {
                            HStack {
                                Text("Access Code")
                                    .font(.custom(CustomFontInter.Bold, size: 14))
                                Spacer()
                            }
                            .foregroundColor(isAccessCode ? .white : .black)
                            .padding(.horizontal,30)
                            .padding(.vertical,15)
                            .background(isAccessCode ? ThemeColor.blue : .white)
                            .overlay {
                                Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                            }
                            .clipShape(Capsule())
                        }
                        
                        if isAccessCode {
                            HStack(spacing: 8) {
                                TextField("Enter access code", text: $accessCode)
                                    .autocorrectionDisabled()
                                    .textInputAutocapitalization(.never)
                                    .font(.custom(CustomFontInter.Medium, size: 15))
                                    .frame(maxWidth: .infinity,alignment: .leading)
                            }
                            .padding(.horizontal,30)
                            .padding(.vertical,14)
                            .background(
                                Capsule()
                                    .fill(.white)
                                    .background(Capsule()
                                        .stroke(Color(uiColor: UIColor(red: 31/255, green: 120/255, blue: 1, alpha: 0.26))))
                            )
                        }
                        Button {
                            subscriptionOption = -1
                            isAccessCode = false
                            accessCode = ""
                            continueWithFree.toggle()
                        } label: {
                            HStack {
                                Text("Or continue with free trial")
                                    .font(.custom(CustomFontInter.Bold, size: 14))
                                Spacer()
                            }
                            .foregroundColor(continueWithFree ? .white : .black)
                            .padding(.horizontal,30)
                            .padding(.vertical,15)
                            .background(continueWithFree ? ThemeColor.blue : .white)
                            .overlay {
                                Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
                            }
                            .clipShape(Capsule())
                        }
                    }
                    
                    Spacer()
                    
                    Button {
                        if self.subscriptionOption != -1 {
                            viewModel.createSubscription(id: self.viewModel.subscriptionPlan[self.subscriptionOption].paypalPlanID?.description ?? "")
                        } else if isAccessCode {
                            viewModel.subscribedWithAccesCode(self.accessCode)
                        } else if continueWithFree {
                            viewModel.getFreeTrail()
                        }
                    } label: {
                        Text("Purchase")
                    }
                    .buttonStyle(PrimaryButton())
                    .padding(.bottom,16)
                }
            }
            .padding(.horizontal,24)
            .navigationBarBackButtonHidden()
        }
        .onTapGesture {
            UIApplication.shared.endEditing()
        }
        .overlay{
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
        .task {
            viewModel.getSubscriptionPackages()
        }
        .onReceive(viewModel.$isSubscriptionCompleted){ success in
            if success {
                NavigationUtil.popToRootView()
                dismiss()
            }
        }
        .navigationBarBackButtonHidden()
    }
    
    var topView: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            }
            Spacer()
        }
    }
}

#Preview {
    SubscriptionPlanView()
}


struct SubscriptionPlanButtonView: View {
    
    @Binding var isSelected: Bool
    
    init(_ isSelected: Binding<Bool>) {
        self._isSelected = isSelected
    }
    
    var body: some View {
        VStack {
            HStack {
                Text("Yearly")
                    .font(.custom(CustomFontInter.Bold, size: 14))
                Spacer()
                Text("$ 94.80")
                    .font(.custom(CustomFontInter.Bold, size: 16))
            }
            HStack {
                Text("-66% Discount")
                    .font(.custom(CustomFontInter.Regular, size: 10))
                Spacer()
                Text("every year")
                    .font(.custom(CustomFontInter.Regular, size: 10))
            }
        }
        .foregroundColor(isSelected ? .white : .black)
        .padding(.horizontal,30)
        .padding(.vertical,10)
        .background(isSelected ? ThemeColor.blue : .white)
        .overlay {
            if !isSelected {
                Capsule().stroke(ThemeColor.blue.opacity(0.26),lineWidth: 1.0)
            }
        }
        .clipShape(Capsule())
    }
}


