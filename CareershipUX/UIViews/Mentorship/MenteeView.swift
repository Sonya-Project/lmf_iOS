//
//  MenteeView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 12/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct MenteeView: View {
    @EnvironmentObject var profile: TabBarViewModel
    @State var isExploreSelected: Bool = true
    @State var isRequestSelected: Bool = false
    @State var isMentorSelected: Bool = false
    @State var isYourMentorSelected: Bool = false
    @State var showBottomModal: Bool = false
    @State var searchMentor: String = ""
    @State var showRequestView: Bool = false
    var mentorId: Int?
    var isStatusApproved: Bool
    @GestureState var gestureOffset: CGFloat = 0.0
    
    @StateObject var viewModel = MenteeViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack {
                HStack(spacing: 20) {
                    Button {
                        isExploreSelected = true
                        isRequestSelected = false
                        isMentorSelected = false
                        isYourMentorSelected = false
                    } label: {
                        Text("Explore")
                            .font(.custom(CustomFontInter.Bold, size: 18))
                            .foregroundStyle(isExploreSelected ? ThemeColor.blue : .black)
                    }
                    if isStatusApproved {
                        Button {
                            isExploreSelected = false
                            isYourMentorSelected = true
                            viewModel.viewMyMentor()
                        } label: {
                            Text("Your Mentor")
                                .font(.custom(CustomFontInter.Bold, size: 18))
                                .foregroundStyle(isYourMentorSelected ? ThemeColor.blue : .black)
                        }
                    } else {
                        Button {
                            isExploreSelected = false
                            isRequestSelected = false
                            isMentorSelected = true
                            viewModel.findMentor()
                        } label: {
                            Text("Find Mentor")
                                .font(.custom(CustomFontInter.Bold, size: 18))
                                .foregroundStyle(isMentorSelected ? ThemeColor.blue : .black)
                        }
                        Button {
                            isExploreSelected = false
                            isRequestSelected = true
                            isMentorSelected = false
                            viewModel.getMentorRequest()
                        } label: {
                            Text("Your Requests")
                                .font(.custom(CustomFontInter.Bold, size: 18))
                                .foregroundStyle(isRequestSelected ? ThemeColor.blue : .black)
                                .lineLimit(1)
                        }
                    }
                }
                .frame(maxWidth: .infinity,alignment: .leading)
                .padding(.horizontal,24)
                .padding(.top,12)
                
                if isMentorSelected {
                    mentorView
                } else if isRequestSelected {
                    if self.viewModel.mentorRequestList.count > 0 {
                        mentorRequestView
                    } else {
                        Spacer()
                        Text("Oops! No requests.")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal,24)
                        Spacer()
                    }
                } else if isYourMentorSelected {
                    yourMentorView
                }  else {
                    MentorMenteeExploreView()
                }
            }
            
            requestMentorView
            if self.showRequestView {
                requestAccepRejectMentorView
            }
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
    }
    
    var mentorView: some View {
        VStack {
            searchTextFieldView
                .padding(.top,14)
                .padding(.horizontal,21)
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible(),spacing: 8),GridItem(.flexible(),spacing: 8)],spacing: 8){
                    ForEach(self.viewModel.mentors,id: \.self) { mentor in
                        NavigationLink {
                            ProfileView(id: mentor.user_id ?? -1,
                                        isMentor: true,
                                        mentorId: mentor.id ?? -1, requestSent: (mentor.mentee_connect_requests?.count ?? 0) > 0)
                        } label: {
                            SuggestedMentorCardView(image: mentor.image ?? "",
                                                    name: mentor.full_name ?? "",
                                                    description: "\(mentor.support ?? "") at \(mentor.programme ?? "")") {
                                self.viewModel.id = mentor.id ?? -1
                                withAnimation {
                                    self.viewModel.requestOffset = -(UIScreen.main.bounds.height - 356)
                                    self.viewModel.requestLastOffset = self.viewModel.requestOffset
                                }
                            }
                        }
                    }
                }
                .padding(.bottom,24)
                .padding(.top,14)
                .padding(.horizontal,21)
            }
        }
        
    }
    
    var requestMentorView: some View {
        ZStack {
            if self.viewModel.requestOffset != 0 {
                Color.gray
                    .opacity((-self.viewModel.requestOffset / UIScreen.main.bounds.height) * 0.7)
                    .ignoresSafeArea(.all,edges: .top)
            }
            
            GeometryReader { proxy in
                let height = proxy.frame(in: .global).height
                ZStack {
                    ThemeColor.background
                        .cornerRadius(16, corners: [.topLeft,.topRight])
                    
                    VStack(alignment: .leading) {
                        Text("Message")
                            .font(.custom(CustomFontInter.Bold, size: 16))
                        
                        TextEditor(text: $viewModel.requestMessage)
                            .font(.custom(CustomFontInter.Regular, size: 15))
                            .transparentScrolling()
                            .padding()
                            .frame(height: 200)
                            .cornerRadius(28, corners: .allCorners)
                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
                            .overlay {
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(ThemeColor.lightBlue)
                            }
                        
                        Button {
                            UIApplication.shared.endEditing()
                            withAnimation {
                                self.viewModel.requestOffset = 0
                                self.viewModel.requestLastOffset = 0
                            }
                            
                        } label: {
                            Text("Cancel")
                        }
                        .buttonStyle(SecondryButton())
                        .padding(.top,20)
                        
                        Button {
                            UIApplication.shared.endEditing()
                            viewModel.sendMentorRequest(id: self.viewModel.id , message: viewModel.requestMessage)
                        } label: {
                            Text("Send Mentorship Request")
                        }
                        .buttonStyle(PrimaryButton(color: ThemeColor.blue))
                    }
                    .frame(maxHeight: .infinity,alignment: .top)
                    .padding(.horizontal,24)
                    .padding(.top,24)
                }
                .offset(y: (height) + 34)
                .offset(y: -self.viewModel.requestOffset > 0 ? -self.viewModel.requestOffset <= (height) ?  self.viewModel.requestOffset : -(height) : 0)
                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
                    out = value.translation.height
                    print(value.translation.height)
                    DispatchQueue.main.async {
                        self.self.viewModel.requestOffset = gestureOffset + self.viewModel.requestLastOffset
                    }
                }).onEnded({ value in
                    let y = value.translation.height
                    withAnimation {
                        if y > 100 {
                            self.viewModel.requestOffset = 0
                            UIApplication.shared.endEditing()
                        } else if y < -100 {
                            self.viewModel.requestOffset = -height
                        } else if y < 100 {
                            self.viewModel.requestOffset = -height
                        }
                        self.viewModel.requestLastOffset = self.viewModel.requestOffset
                        
                    }
                }))
            }
        }
    }
    
//    var requestAccepRejectMentorView: some View {
//        ZStack {
//            if self.viewModel.requestOffset1 != 0 {
//                Color.gray
//                    .opacity((-self.viewModel.requestOffset1 / UIScreen.main.bounds.height) * 0.7)
//                    .ignoresSafeArea(.all,edges: .top)
//            }
//            
//            GeometryReader { proxy in
//                let height = proxy.frame(in: .global).height
//                ZStack {
//                    ThemeColor.background
//                        .cornerRadius(16, corners: [.topLeft,.topRight])
//                    
//                    VStack(alignment: .leading) {
//                        Text("Message")
//                            .font(.custom(CustomFontInter.Bold, size: 16))
//                        
//                        Text(viewModel.requestMessage)
//                            .font(.custom(CustomFontInter.Regular, size: 15))
//                            .padding()
//                            .frame(height: 200)
//                            .cornerRadius(28, corners: .allCorners)
//                            .background(RoundedRectangle(cornerRadius: 28).fill(.white.opacity(0.6)))
//                            .overlay {
//                                RoundedRectangle(cornerRadius: 28)
//                                    .stroke(ThemeColor.lightBlue)
//                            }
//                        
//                        Button {
//                            UIApplication.shared.endEditing()
//                            withAnimation {
//                                self.viewModel.requestOffset1 = 0
//                                self.viewModel.requestLastOffset1 = 0
//                            }
//                            
//                        } label: {
//                            Text("Close")
//                        }
//                        .buttonStyle(SecondryButton())
//                        .padding(.top,20)
//                        
//                        Button {
//                            UIApplication.shared.endEditing()
//                            viewModel.cancelMentorRequest(id: -1)
//                        } label: {
//                            Text("Cancel Mentorship Request")
//                        }
//                        .buttonStyle(PrimaryButton(color: ThemeColor.pink))
//                    }
//                    .frame(maxHeight: .infinity,alignment: .top)
//                    .padding(.horizontal,24)
//                    .padding(.top,24)
//                }
//                .offset(y: (height) + 34)
//                .offset(y: -self.viewModel.requestOffset1 > 0 ? -self.viewModel.requestOffset1 <= (height) ?  self.viewModel.requestOffset1 : -(height) : 0)
//                .gesture(DragGesture().updating($gestureOffset, body: { value, out, _ in
//                    out = value.translation.height
//                    print(value.translation.height)
//                    DispatchQueue.main.async {
//                        self.self.viewModel.requestOffset1 = gestureOffset + self.viewModel.requestLastOffset1
//                    }
//                }).onEnded({ value in
//                    let y = value.translation.height
//                    withAnimation {
//                        if y > 100 {
//                            self.viewModel.requestOffset1 = 0
//                            UIApplication.shared.endEditing()
//                        } else if y < -100 {
//                            self.viewModel.requestOffset1 = -height
//                        } else if y < 100 {
//                            self.viewModel.requestOffset1 = -height
//                        }
//                        self.viewModel.requestLastOffset1 = self.viewModel.requestOffset1
//                        
//                    }
//                }))
//            }
//        }
//    }
    
    var requestAccepRejectMentorView: some View {
        RequestView()
    }
    
    var searchTextFieldView: some View {
        HStack(spacing: 3) {
            Image("searchmagnifier")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 24,height: 24)
            
            TextField("Search Mentor", text: $searchMentor)
                .font(.custom(CustomFontInter.Medium, size: 15))
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
                .keyboardType(.default)
                .submitLabel(.search)
                .onSubmit {
                    if searchMentor == "" {
                        viewModel.findMentor()
                    } else {
                        viewModel.searchMentor(search: searchMentor)
                    }
                }
        }
        .frame(maxWidth: .infinity)
        .frame(height: 54)
        .padding(.horizontal,15)
        .background(
            Capsule()
                .fill(Color.white)
        )
        .overlay {
            Capsule()
                .stroke(ThemeColor.lightBlue,lineWidth: 1)
        }
    }
    
    var mentorRequestView: some View {
        ScrollView {
            LazyVStack {
                ForEach(self.viewModel.mentorRequestList,id:\.self) { mentor in
                    NavigationLink {
                        
                    } label: {
                        MentorRequestCellView(isDisabled: false,
                                              requestStatus: mentor.status ?? "",
                                              fullName: mentor.mentor_request_form?.mentorRequestFormUser?.full_name ?? "",
                                              requestedMessage: mentor.message ?? "",
                                              image: mentor.mentor_request_form?.mentorRequestFormUser?.image ?? "",
                                              requestButtonTapped: {
                            withAnimation {
                                self.showRequestView.toggle()
                                self.viewModel.id = mentor.id ?? -1
                                self.viewModel.requestMessage = mentor.message ?? ""
                                self.viewModel.requestOffset1 = -(UIScreen.main.bounds.height - 356)
                                self.viewModel.requestLastOffset1 = self.viewModel.requestOffset1
                            }
                        })
                        .padding(.horizontal,21)
                    }
                }
            }
        }
        
        /*Group {
            if #available(iOS 16.0, *) {
                List {
                    ForEach(self.viewModel.mentorRequestList,id:\.self) { mentor in
                        MentorRequestCellView(isDisabled: false, 
                                              requestStatus: mentor.status ?? "",
                                              fullName: mentor.mentor_request_form?.mentorRequestFormUser?.full_name ?? "",
                                              requestedMessage: mentor.message ?? "",
                                              image: mentor.mentor_request_form?.mentorRequestFormUser?.image ?? "",
                                              requestButtonTapped: {
                        })
                        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        .listRowSeparatorTint(ThemeColor.blue.opacity(0.26))
                        .listRowBackground(ThemeColor.background)
                        .alignmentGuide(.listRowSeparatorLeading) { dimension in
                            return 0
                        }
                    }
                }
                .listStyle(.plain)
                .background(ThemeColor.background)
                .padding(.horizontal,24)
                .scrollContentBackground(.hidden)
            } else {
                {
                    ForEach(self.viewModel.mentorRequestList,id:\.self) { mentor in
                        MentorRequestCellView(isDisabled: false,
                                              requestStatus: mentor.status ?? "",
                                              fullName: mentor.mentor_request_form?.mentorRequestFormUser?.full_name ?? "",
                                              requestedMessage: mentor.message ?? "",
                                              image: mentor.mentor_request_form?.mentorRequestFormUser?.image ?? "",
                                              requestButtonTapped: {
                        })
                        .listRowInsets(EdgeInsets(top: 0, leading: 0, bottom: 0, trailing: 0))
                        .listRowSeparatorTint(ThemeColor.blue.opacity(0.26))
                        .listRowBackground(ThemeColor.background)
                    }
                }
                .listStyle(.plain)
                .background(ThemeColor.background)
                .padding(.horizontal,24)
            }
        }
        */
    }
    
    var yourMentorView: some View {
        VStack {
            ScrollView {
                VStack {
                    Text(viewModel.myMentorProfile?.mentor_request_form?.full_name ?? "")
                        .font(.custom(CustomFontInter.Bold, size: 24))
                        .lineLimit(2)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal,10)
                        .padding(.top,73)
                    
                    profileDetailStackView
                        .padding(.top, 17.5)
                        .overlay(alignment: .top) {
                            HStack {
                                NavigationLink {
                                    ProfileView(id: self.viewModel.myMentorProfile?.mentee_connect_requests?.first?.mentor_user_id ?? -1)
                                } label: {
                                    Text("View Profile")
                                }
                                .buttonStyle(PrimaryButton(color: ThemeColor.blue,height: 35))
                                
                                NavigationLink {
                                    ChatView(id: self.viewModel.myMentorProfile?.mentee_connect_requests?.first?.mentor_user_id ?? -1,
                                             senderImage: self.viewModel.myMentorProfile?.mentor_request_form?.image ?? "",
                                             name: self.viewModel.myMentorProfile?.mentor_request_form?.full_name ?? "")
                                    .environmentObject(profile)
                                } label: {
                                    Text("Chat")
                                }
                                .buttonStyle(PrimaryButton(color: ThemeColor.blue,height: 35))
                            }
                            .padding(.horizontal,20)
                        }
                }
                .frame(maxWidth: .infinity)
                .background {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(ThemeColor.lightBlue)
                }
                .overlay(alignment: .topTrailing){
                    Button{
                        withAnimation {
                            
                        }
                    } label: {
                        Image("more")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 20)
                            .frame(width: 20)
                            .foregroundStyle(ThemeColor.blue)
                            .padding(.all,10)
                    }
                }
                .overlay(alignment: .top){
                    profileImageView
                        .offset(y: -63.5)
                }
                .padding(.horizontal,24)
                .padding(.top,63.5)
            }
        }
    }
    
    var profileImageView: some View {
        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(viewModel.myMentorProfile?.mentor_request_form?.image ?? "")")).onSuccess { image, data, cache in
        }
        .resizable()
        .placeholder {
            RoundedRectangle(cornerRadius: 63.5)
                .fill(.white)
                .frame(width: 127,height: 127)
            
        }
        .scaledToFill()
        .frame(width: 127,height: 127)
        .clipShape(Circle())
        .shadow(color: Color.black.opacity(0.1),radius: 10,x:1,y: 2)
    }
    
    var profileDetailStackView: some View {
        VStack(alignment: .leading, spacing: 10) {
            aboutYouSection
                .padding(.top,20)
            programDetailView
        }
        .background(ThemeColor.lightBlue.opacity(0.26))
        .cornerRadius(12, corners: [.bottomLeft,.bottomRight])
    }
    
    var aboutYouSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Your Message")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            Text(viewModel.myMentorProfile?.mentee_connect_requests?.first?.message ?? "")
                .font(.custom(CustomFontInter.Regular, size: 15))
                .frame(maxWidth: .infinity,alignment: .leading)
        }
        .padding(.horizontal,11)
        .padding(.top,20)
    }
    
    var programDetailView: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Program Details")
                .font(.custom(CustomFontInter.Bold, size: 16))
            
            HStack {
                VStack {
                    Text("Started On")
                        .font(.custom(CustomFontInter.Medium, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    Text("\(self.viewModel.myMentorProfile?.mentee_connect_requests?.first?.start_date?.formattedDate(format: "E MMM yyyy") ?? "-")")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                }
                
                VStack {
                    Text("Ending On")
                        .font(.custom(CustomFontInter.Medium, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                    Text("\(self.viewModel.myMentorProfile?.mentee_connect_requests?.first?.end_date?.formattedDate(format: "E MMM yyyy") ?? "-")")
                        .font(.custom(CustomFontInter.Regular, size: 15))
                        .frame(maxWidth: .infinity,alignment: .leading)
                }
            }
            

        }
        .padding(.horizontal,11)
        .padding(.top,20)
        .padding(.bottom,30)
    }
}

#Preview {
    MenteeView(isStatusApproved: true)
}


struct SuggestedMentorCardView: View {
    
    var image: String
    var name: String
    var description: String
    var requestCallBack: (()->Void)
    
    var body: some View {
        ZStack {
            VStack(spacing: 10) {
                WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(image)")).onSuccess { image, data, cache in
                }
                .resizable()
                .placeholder {
                    Circle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 92,height: 92)
                }
                .aspectRatio(contentMode: .fill)
                .frame(width: 92,height: 92)
                .clipShape(Circle())
                
                
                
                Text(name)
                    .font(.custom(CustomFontInter.SemiBold, size: 16))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .padding(.top,4)
                
                Text(description)
                    .font(.custom(CustomFontInter.Medium, size: 12))
                    .foregroundColor(.black)
                    .lineLimit(2)
                    .padding(.top,4)
                
                Spacer()
                Button {
                    requestCallBack()
                } label: {
                    HStack(spacing: 3) {
                        Image("cap")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 15,height: 14)
                            .foregroundStyle(ThemeColor.blue)
                        Text("Request Mentorship")
                            .font(.custom(CustomFontInter.Bold, size: 12))
                            .foregroundColor(ThemeColor.blue)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                    //.frame(width: 118,height: 28)
                    .frame(height: 28)
                    .padding(.horizontal,10)
                    .overlay {
                        Capsule().stroke(ThemeColor.blue,lineWidth: 1)
                    }
                }
            }
            .padding(.top, 21)
            .padding(.bottom,19)
            .padding(.horizontal,16)
        }
        .frame(maxWidth: .infinity)
        //.frame(height: 205)
        .background(LinearGradient(colors: [
            ThemeColor.lightBlue.opacity(0.7),
            Color(uiColor:UIColor(red: 0.121, green: 0.472, blue: 1, alpha: 0))
        ], startPoint: .top, endPoint: .bottom))
        .cornerRadius(12, corners: [.allCorners])
        .overlay {
            RoundedRectangle(cornerRadius: 12).stroke(ThemeColor.lightBlue)
        }
    }
}
