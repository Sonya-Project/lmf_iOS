//
//  MentorMenteeExploreView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/11/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct MentorMenteeExploreView: View {
    
    @EnvironmentObject var profile: TabBarViewModel
    @State var selectedQouteIndex: Int = 0
    @StateObject var viewModel = MentorMenteeExploreViewModel()
    
    
    var body: some View {
        ScrollView {
            VStack {
                if viewModel.quotes.count > 0 {
                    quoteSection
                }
                
                if viewModel.resources.count > 0 {
                    resourcesSection
                }
                
                if viewModel.interestBaseCourseList.count > 0 {
                    masterclassSection
                }
                
                if viewModel.recentlyJoined.count > 0 {
                    recentlyJoinedSection
                }
                if viewModel.events.count > 0 {
                    eventsSection
                }
                
            }
            .padding(.bottom,16)
        }
        .onAppear {
            viewModel.getExploreData()
        }
        .alert(isPresented: $viewModel.isFailed) {
            Alert(
                title: Text("Error"),
                message: Text("\(viewModel.errorMessage)")
            )
        }
    }
    
    var quoteSection: some View {
        VStack {
            TabView(selection: $selectedQouteIndex) {
                ForEach(0..<viewModel.quotes.count,id:\.self) { index in

                    GeometryReader { proxy in
                        
                        WebImage(url: URL(string: "\(NetworkManager.shared.imageURL)\(self.viewModel.quotes[index].image ?? "")")).onSuccess { image, data, cache in
                        }
                        .resizable()
                        .placeholder {
                            RoundedRectangle(cornerRadius: 12)
                                .fill(ThemeColor.unSelectedGray)
                                .frame(maxWidth: .infinity)
                                .frame(height:224)
                                .overlay {
                                    ProgressView()
                                }
                            
                        }
                        .scaledToFill()
                        .frame(width: proxy.frame(in: .global).width)
                        .frame(height:224)
                        .clipped()
                        .cornerRadius(12, corners: .allCorners)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal,24)
                    .padding(.vertical,24)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .frame(maxWidth: .infinity)
            .frame(height: 272)
            
            HStack(spacing: 8) {
                ForEach(0..<viewModel.quotes.count,id:\.self) { index in
                    Capsule()
                        .fill(ThemeColor.pink)
                        .frame(width:index == selectedQouteIndex ? 24 : 8,height: 8)
                }
            }
        }

    }
    
    var resourcesSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Resources")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                Spacer()
                NavigationLink {
                    ExploreListingView(section: .resources)
                } label: {
                    HStack {
                        Text("See All")
                            .font(.custom(CustomFontInter.Medium, size: 15))
                        Image(systemName: "chevron.forward")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 10, height: 10)
                    }
                }
                .disabled(viewModel.resources.count == 0)
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(180))],spacing: 15) {
                    ForEach(viewModel.resources,id:\.self) { resource in
                        NavigationLink {
                            ResouceDetails(resource.resourcesAttachments?.first?.image ?? "")
                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: resource.resourcesAttachments?.first?.image ?? "",
                                         title: resource.title ?? "")
                            .frame(width: 180)
                        }
                    }
                }
                .padding(.horizontal,24)
                .padding(.vertical,24)
            }
        }
    }
    
    var masterclassSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Masterclasses")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                Spacer()
                NavigationLink {
                    ExploreListingView(section: .masterclasses)
                } label: {
                    HStack {
                        Text("See All")
                            .font(.custom(CustomFontInter.Medium, size: 15))
                        Image(systemName: "chevron.forward")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 10, height: 10)
                    }
                }
                .disabled(viewModel.interestBaseCourseList.count == 0)
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(180))],spacing: 15) {
                    ForEach(viewModel.interestBaseCourseList,id:\.self) { course in
                        NavigationLink {
                           
                            CourseDetailScreen((course.courseID ?? 0).description)
                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: course.courseImage ?? "",
                                         title: course.courseName ?? "",
                                         category: course.categoryName ?? "",
                                         rate: Int(course.courseRating ?? "0") ?? 0)
                            .frame(width: 180)
//                            .onTapGesture {
//                                viewModel.isActiveForCourseDetail = true
//                            }
                        }
                    }
                }
                .padding(.horizontal,24)
                .padding(.vertical,24)
            }
        }
    }
    
    var recentlyJoinedSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Recently Joined")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                
                Spacer()
                
                NavigationLink {
                    
                } label: {
                    HStack {
                        Text("See All")
                            .font(.custom(CustomFontInter.Medium, size: 15))
                        Image(systemName: "chevron.forward")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 10, height: 10)
                    }
                }
                .disabled(viewModel.recentlyJoined.count == 0)
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(100))],spacing: 15){
                    ForEach(viewModel.recentlyJoined,id: \.self) { user in
                        VStack {
                            RoundedBorderedImage(image: user.image ?? "", size: CGSize(width: 80, height: 80), id: user.id ?? 0)
                            
                            Text(user.fullName ?? "")
                                .font(.custom(CustomFontInter.SemiBold, size: 12))
                                .foregroundColor(Color.black.opacity(0.67))
                                .lineLimit(1)
                        }
                        .frame(width: 80)
                    }
                }
                .padding(.horizontal,24)
                .padding(.vertical,24)
            }
        }
    }
    
    var eventsSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Events")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                
                Spacer()
                
                NavigationLink {
                    ExploreListingView(section: .mentorEvent)
                } label: {
                    HStack {
                        Text("See All")
                            .font(.custom(CustomFontInter.Medium, size: 15))
                        Image(systemName: "chevron.forward")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 10, height: 10)
                    }
                }
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            
            VStack(spacing: 15) {
                ForEach(self.viewModel.events,id: \.self) { event in
                    EventCardView(image: event.image ?? "",
                                  name: event.name ?? "",
                                  description: event.upcomingEventDescription ?? "",
                                  startDate: event.startDate ?? "",
                                  time: event.createdAt ?? "")
                }
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
}

#Preview {
    MentorMenteeExploreView()
}
