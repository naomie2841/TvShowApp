//
//  VideoPlayer.swift
//  TvShow
//
//  Created by Naomie Mimouni on 22/09/2025.
//

import SwiftUI
import AVKit
import WebKit

struct VideoPlayerView: View {
    let video : Video
    
    var provider: VideoProvider {
        VideoProvider(site: video.site ?? "direct")
    }
    
    var body: some View {
        Group {
            switch provider {
            case .youtube :
                YouTubePlayerView(videoId: video.key ?? "")
            case .direct :
                if let url = provider.embedURL(for: video.key ?? "" ){
                    VideoPlayer(player: AVPlayer(url: url))
                }
                else {
                    Text("Unsupported trailer site: \(video.site)")
                        .foregroundColor(.red)
                }
            }
        }
        .frame(maxWidth: .infinity)                    // ← Ajoutez ça
        .aspectRatio(16/9, contentMode: .fit)
        .cornerRadius(12)
        .padding(.horizontal, 10)
    }
}
