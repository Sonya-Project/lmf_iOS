//
//  SavedItemView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 22/11/2023.
//

import SwiftUI

struct SavedItemView: View {
    @Environment (\.dismiss) var dismiss
    @EnvironmentObject var profile: TabBarViewModel
    
    @StateObject var viewModel = SavedItemViewModel()
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                topNav
                ScrollView {
                    VStack {
                        if viewModel.blogs.count > 0 {
                            blogSection
                        }
                        if viewModel.podcasts.count > 0 {
                            podcastsSection
                        }
                    }
                }
            }
        }
        .navigationBarBackButtonHidden()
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
        .onAppear{
            viewModel.getAllSavedItems()
        }
    }
    
    var topNav: some View {
        ZStack {
            Text("Saved Items")
                .font(.custom(CustomFontInter.Bold, size: 22))
        }
        .frame(maxWidth: .infinity)
        .frame(height: 40)
        .overlay(alignment: .leading) {
            Button {
                dismiss()
            } label: {
                Image("BackArrow")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 20,height: 20)
            }
        }
        .padding(.horizontal,24)
    }
    
    var blogSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Blogs")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                Spacer()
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
    
    var podcastsSection: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Podcasts")
                    .font(.custom(CustomFontInter.Bold, size: 20))
                
                Spacer()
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
}

#Preview {
    SavedItemView()
}
