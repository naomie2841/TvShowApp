//
//  YoutubePlayerView.swift
//  TvShow
//
//  Created by Naomie Mimouni on 25/09/2025.
//

import SwiftUI

struct YouTubePlayerView: UIViewRepresentable {
    let videoId: String
    @State private var isReady = false
    
    func makeUIView(context: Context) -> YTPlayerView {
        let playerView = YTPlayerView()
        
        // Configuration améliorée
        let playerVars: [String: Any] = [
            "playsinline": 1,
            "controls": 1,
            "showinfo": 0,
            "rel": 0,
            "modestbranding": 1,
            "iv_load_policy": 3,
            "color": "white",
            "fs": 0, // Désactive le plein écran
            "cc_load_policy": 0
        ]
        
        playerView.load(withVideoId: videoId, playerVars: playerVars)
        
        // Styling
        playerView.layer.cornerRadius = 16
        playerView.clipsToBounds = true
        playerView.backgroundColor = UIColor.black
        
        // Shadow
        playerView.layer.shadowColor = UIColor.black.cgColor
        playerView.layer.shadowOffset = CGSize(width: 0, height: 4)
        playerView.layer.shadowRadius = 12
        playerView.layer.shadowOpacity = 0.3
        
        // Border
        playerView.layer.borderWidth = 1
        playerView.layer.borderColor = UIColor.white.cgColor
    
        
        return playerView
    }
    
    func updateUIView(_ uiView: YTPlayerView, context: Context) {
        // Pas de mise à jour nécessaire pour le moment
    }
}


