//
//  CustomYtPlayer.swift
//  CareershipUX
//
//  Created by Apple on 01/09/2022.
//

import Foundation

import SwiftUI
import youtube_ios_player_helper
//import YouTubePlayerKit
//
//struct CustomYtPlayer:View {
//   
//    @Binding var FrString:String
//    
//    func updateYTLink(valFrString:String)->YouTubePlayer{
//        return YouTubePlayer.init(source: YouTubePlayer.Source.url(valFrString), configuration: YouTubePlayer.Configuration())
//    }
//    
//   
//    var body: some View{
//      
//        YouTubePlayerView(self.updateYTLink(valFrString: FrString)) { state in
//            // Overlay ViewBuilder closure to place an overlay View
//            // for the current `YouTubePlayer.State`
//            switch state {
//            case .idle:
//                ProgressView()
//            case .ready:
//                EmptyView()
//            case .error(let error):
//                Text(verbatim: "YouTube player couldn't be loaded")
//            }
//        }
//        
//    }
//    
//}
struct CustomYtPlayer: UIViewRepresentable {
    var videoID : String
    
    func makeUIView(context: Context) -> YTPlayerView {
        
       let videoId = videoID.replacingOccurrences(of: "https://www.youtube.com/watch?v=", with: "")
        
        let playerView = YTPlayerView()
        playerView.load(withVideoId: videoId)
        return playerView
    }
    
    func updateUIView(_ uiView: YTPlayerView, context: Context) {
        //
    }
}

extension String {
    var embed: String {
        var strings = self.components(separatedBy: "/")
        let videoId = strings.last ?? ""
        strings.removeLast()
        let embedURL = strings.joined(separator: "/") + "embed/\(videoId)"
        return embedURL
    }
}
