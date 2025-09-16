//
//  ExploreListingView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 17/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ExploreListingView: View {
    
    enum ExploreViewCase: String {
        case blogs = "Convo"
        case recentlyJoined = "Recently Joined"
        case podcast = "Podcasts"
        case resources = "Resources"
        case masterclasses = "Masterclasses"
        case mentorEvent = "Mentorship Program Events"
    }
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject private var viewModel = ExploreListingViewModel()
    var section: ExploreViewCase
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topNav
                switch section {
                case .recentlyJoined:
                    recentlyJoinedList
                case .blogs:
                    blogsListing
                case .podcast:
                    podcastListing
                case .resources:
                    resourcesListing
                case .masterclasses:
                    blogsListing
                case .mentorEvent:
                    eventListing
                }
            }
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(true)
        }
        .overlay{
            if viewModel.isLoading {
                ShadowedProgressViews()
            }
        }
        .alert("Error", isPresented: $viewModel.isFailed) {
        } message: {
            Text(viewModel.errorMessage)
        }
        .onAppear {
            switch section {
            case .recentlyJoined:
                viewModel.viewAllRecentlyJoinedUser()
            case .blogs:
                viewModel.viewAllBlogs()
            case .podcast:
                viewModel.viewAllPodcasts()
            case .resources:
                viewModel.viewAllResources()
            case .masterclasses:
                viewModel.interestBaseCourse()
            case .mentorEvent:
                viewModel.mentorEventsList()
            }
            
        }
    }
    
    var topNav: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
            }
            
            Text(section.rawValue)
                .font(.custom(CustomFontInter.Bold, size: 22))
            Spacer()
        }
        .padding(.horizontal,24)
    }
    
    var recentlyJoinedList: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(),spacing: 7),GridItem(.flexible(),spacing: 7)],spacing: 7){
                ForEach(viewModel.recentlyJoined,id: \.self) { item in
                    RecentlyJoinedConnectionView(image: item.image ?? "",
                                                 fullName: item.fullName ?? "",
                                                 currentlyDo: item.gender ?? "",
                                                 recentData: item)
                        .frame(maxWidth: .infinity)
                }
            }
            .padding(.horizontal,24)
            .padding(.bottom,24)
            .padding(.top,30)
        }
        .onAppear{
           print("sdsdss")
        }
    }
    
    
    var resourcesListing: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(),spacing: 15),GridItem(.flexible(),spacing: 15)] ,spacing: 15){
                if self.section == .resources {
                    ForEach(viewModel.resources,id:\.self) { resource in
                        NavigationLink {
//                            BlogView(resource.id ?? -1)
//                                .environmentObject(profile)
                            
                            ResouceDetails(resource.resourcesAttachments?.first?.image ?? "")
                            
                          //  BlogView(<#T##id: Int##Int#>)
                        } label: {
                            BlogCardView(image: resource.resourcesAttachments?.first?.image ?? "",
                                         title: resource.title ?? "")
                        }
                    }
                } else if self.section == .masterclasses {
                    ForEach(viewModel.interestBaseCourseList,id:\.self) { course in
                        NavigationLink {
                            
                        } label: {
                            BlogCardView(image: course.courseImage ?? "",
                                         title: course.courseName ?? "",
                                         category: course.categoryName ?? "",
                                         rate: Int(course.courseRating ?? "0") ?? 0)
                        }
                    }
                } else {
                    ForEach(viewModel.blogs,id:\.self) { blog in
                        NavigationLink {
                            BlogView(blog.id ?? -1)
                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: blog.image ?? "",
                                         title: blog.title ?? "")
                        }
                    }
                }
                
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
    
    var blogsListing: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(),spacing: 15),GridItem(.flexible(),spacing: 15)] ,spacing: 15){
                if self.section == .resources {
                    ForEach(viewModel.resources,id:\.self) { resource in
                        NavigationLink {
//                            BlogView(resource.id ?? -1)
//                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: resource.resourcesAttachments?.first?.image ?? "",
                                         title: resource.title ?? "")
                        }
                    }
                } else if self.section == .masterclasses {
                    ForEach(viewModel.interestBaseCourseList,id:\.self) { course in
                        NavigationLink {
                            
                        } label: {
                            
                            BlogCardView(image: course.courseImage ?? "",
                                         title: course.courseName ?? "",
                                         category: course.categoryName ?? "",
                                         rate: Int(course.courseRating ?? "0") ?? 0)
                        }
                    }
                } else {
                    ForEach(viewModel.blogs,id:\.self) { blog in
                        NavigationLink {
                            BlogView(blog.id ?? -1)
                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: blog.image ?? "",
                                         title: blog.title ?? "")
                        }
                    }
                }
                
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
    
    var podcastListing: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible(),spacing: 15),GridItem(.flexible(),spacing: 15)] ,spacing: 15){
                ForEach(viewModel.podcasts,id:\.self) { podcast in
                    NavigationLink{
                        PodcastDetailView(podcast.id ?? -1)
                    } label: {
                        PodCastCardView(image: podcast.image ?? "",
                                        title: podcast.title ?? "",
                                        time: podcast.duration ?? "")
                    }
                }
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
    
    
    var eventListing: some View {
        ScrollView {
            LazyVStack {
                if self.section == .mentorEvent {
                    ForEach(viewModel.mentorEvents,id:\.self) { event in
                        NavigationLink{
                            //PodcastDetailView(podcast.id ?? -1)
                        } label: {
                            EventCardView(image: event.image ?? "",
                                          name: event.name ?? "",
                                          description: event.upcomingEventDescription ?? "",
                                          startDate: event.startDate ?? "",
                                          time: event.createdAt ?? "")
                        }
                    }
                } else {
                    ForEach(viewModel.events,id:\.self) { event in
                        NavigationLink{
                            //PodcastDetailView(podcast.id ?? -1)
                        } label: {
                            EventCardView(image: event.image ?? "",
                                          name: event.name ?? "",
                                          description: event.upcomingEventDescription ?? "",
                                          startDate: event.startDate ?? "",
                                          time: event.createdAt ?? "")
                        }
                    }
                }
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
}

#Preview {
    ExploreListingView(section: .recentlyJoined)
}


struct RecentlyJoinedConnectionView: View {
    
    private let image: String
    private let fullName: String
    private let currentlyDo: String
    private let recedntlyJoinedData: RecentlyJoinedUser?
    @State private var isNavigating = false
    init(image: String, fullName: String, currentlyDo: String, recentData: RecentlyJoinedUser) {
        self.image = image
        self.fullName = fullName
        self.currentlyDo = currentlyDo
        self.recedntlyJoinedData = recentData
    }
    
    var body: some View {
        ZStack {
            NavigationLink(
                destination: ProfileView(id: recedntlyJoinedData?.id ?? 0, canEdit: false, canConnected: true),
                               isActive: $isNavigating
                           ) {
                               
                               EmptyView() // Hidden NavigationLink
                           }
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
                
                
                    
                Text(fullName)
                    .font(.custom(CustomFontInter.SemiBold, size: 16))
                    .lineLimit(1)
                    .padding(.top,4)
                
                Text(currentlyDo)
                    .font(.custom(CustomFontInter.Regular, size: 12))
                    .lineLimit(2)
                
                Spacer()
                Text("3 mutual connections")
                    .font(.custom(CustomFontInter.Regular, size: 10))
                    .lineLimit(1)
                    .foregroundColor(Color(uiColor: UIColor(red: 0.529, green: 0.529, blue: 0.529, alpha: 1)))
            }
            .padding(.top, 21)
            .padding(.bottom,19)
            .padding(.horizontal,16)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 214)
        .background(LinearGradient(colors: [
            ThemeColor.lightBlue.opacity(0.7),
            Color(uiColor:UIColor(red: 0.121, green: 0.472, blue: 1, alpha: 0))
        ], startPoint: .top, endPoint: .bottom))
        .cornerRadius(12, corners: [.allCorners])
        .overlay {
            RoundedRectangle(cornerRadius: 12).stroke(ThemeColor.lightBlue)
        }
        .onTapGesture {
            isNavigating = true
           
        }
    }
}
