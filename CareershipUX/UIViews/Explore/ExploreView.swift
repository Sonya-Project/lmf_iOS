//
//  ExploreView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 08/10/2023.
//

import SwiftUI
import SDWebImageSwiftUI

struct ExploreView: View {
    
    @State var selectedQouteIndex: Int = 0
    @EnvironmentObject var profile: TabBarViewModel
    @StateObject var viewModel = ExploreViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack(spacing: 0) {
                topNav
                ScrollView {
                    VStack {
                        if viewModel.quotes.count > 0 {
                            quoteSection
                        }
                        if viewModel.blogs.count > 0 {
                            blogSection
                        }
                        if viewModel.recentlyJoined.count > 0 {
                            recentlyJoinedSection
                        }
                        if viewModel.podcasts.count > 0 {
                            podcastsSection
                        }
                        if viewModel.events.count > 0 {
                            //TODO: Hidden For Launch
                            eventsSection
                        }
                    }
                }
            }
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
            viewModel.getData()
        }
    }
    
    var topNav: some View {
        ZStack {
            Text("Explore")
                .font(.custom(CustomFontInter.Bold, size: 22))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 40)
        .overlay(alignment: .leading) {
            NavigationProfilePicView()
                .environmentObject(profile)
        }
        .padding(.horizontal,24)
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
    
    var blogSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text(self.viewModel.blogOrConvoTItle)
                    .font(.custom(CustomFontInter.Bold, size: 20))
                Spacer()
                NavigationLink {
                    ExploreListingView(section: .blogs)
                        .environmentObject(profile)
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
                .disabled(viewModel.blogs.count == 0)
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(180))],spacing: 15) {
                    ForEach(viewModel.blogs,id:\.self) { blog in
                        NavigationLink {
                            BlogView(blog.id ?? -1)
                                .environmentObject(profile)
                        } label: {
                            BlogCardView(image: blog.image ?? "",
                                         title: blog.title ?? "")
                            .frame(width: 180)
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
                    ExploreListingView(section: .recentlyJoined)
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
    
    var podcastsSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Podcasts")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                
                Spacer()
                
                NavigationLink {
                    ExploreListingView(section: .podcast)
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
                .disabled(viewModel.podcasts.count == 0)
                .foregroundColor(.gray)
            }
            .padding(.horizontal,24)
            
            ScrollView(.horizontal,showsIndicators: false) {
                LazyHGrid(rows: [GridItem(.fixed(180))],spacing: 15) {
                    ForEach(viewModel.podcasts,id:\.self) { podcast in
                        NavigationLink {
                            PodcastDetailView(podcast.id ?? -1)
                        } label: {
                            PodCastCardView(image: podcast.image ?? "",
                                            title: podcast.title ?? "",
                                            time: podcast.duration ?? "")
                            .frame(width: 180)
                        }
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
                    EventCardListView(eventItems: self.viewModel.events)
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
                    NavigationLink {
                        EventDetailScreen(eventItem:  event)
                    }
                    label: {
                    EventCardView(image: event.image ?? "",
                                  name: event.name ?? "",
                                  description: event.upcomingEventDescription ?? "",
                                  startDate: event.startDate ?? "",
                                  time: event.createdAt ?? "")
                    }
                
                }
            }
            .padding(.horizontal,24)
            .padding(.vertical,24)
        }
    }
}

//#Preview {
//    ExploreView()
//}
