//
//  PodcastDetailView.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 21/10/2023.
//

import SwiftUI
import YouTubePlayerKit

struct PodcastDetailView: View {
    
    @Environment (\.dismiss) var dismiss
    @StateObject var viewModel = PodcastDetailViewModel()
    
    private let id: Int
    init(_ id: Int) {
        self.id = id
    }
    
    var body: some View {
        ZStack {
            ThemeColor.background
                .ignoresSafeArea()
            VStack {
                topNav
                if let podcast = viewModel.podcast {
                    ScrollView(.vertical) {
                        
                        Text(podcast.title ?? "")
                            .foregroundStyle(.black)
                            .font(.custom(CustomFontInter.Bold, size: 24))
                            .frame(maxWidth:.infinity,alignment: .leading)
                            .padding(.horizontal,24)
                        
                        youtubeVideo
                        
                        descriptionView
                        durationView
                    }
                } else {
                    Spacer()
                }
            }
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
            self.viewModel.getPodcastDetail(podcastId: self.id)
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
            
            Spacer()
            
            Button {
            } label: {
                Image("bookmark" )
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 21)
                    .foregroundColor(ThemeColor.blue)
            }
        }
        .padding(.horizontal,24)
    }
    
    var youtubeVideo: some View {
        YouTubePlayerView(YouTubePlayer(stringLiteral: self.viewModel.podcast?.video ?? "")) { state in
            switch state {
            case .idle:
                ProgressView()
            case .ready:
                EmptyView()
            case .error(let error):
                Text(verbatim: "YouTube player couldn't be loaded")
            }
        }
        .frame(height: 219)
        .frame(maxWidth: .infinity)
        .clipped()
    }
    
    var descriptionView: some View {
        VStack(alignment: .leading,spacing: 10) {
            Text("Description")
                .foregroundStyle(.black)
                .font(.custom(CustomFontInter.Bold, size: 18))
            
            
            Text(self.viewModel.podcast?.description ?? "")
                .foregroundStyle(.black)
                .font(.custom(CustomFontInter.Regular, size: 13))
                .multilineTextAlignment(.leading)
            
        }
        .frame(maxWidth:.infinity,alignment: .leading)
        .padding(.top,30)
        .padding(.horizontal,24)
    }
    
    var durationView: some View {
        VStack(alignment: .leading,spacing: 10) {
            Text("Duration")
                .foregroundStyle(.black)
                .font(.custom(CustomFontInter.Bold, size: 18))
            
            
            Text(self.viewModel.podcast?.duration ?? "")
                .foregroundStyle(.black)
                .font(.custom(CustomFontInter.Regular, size: 13))
            
        }
        .frame(maxWidth:.infinity,alignment: .leading)
        .padding(.top,26)
        .padding(.horizontal,24)
    }
}

#Preview {
    PodcastDetailView(-1)
}
