//
//  WebEmbedView.swift
//  TvShow
//
//  Created by Naomie Mimouni on 22/09/2025.
//
import SwiftUI
import WebKit

//For other external player like dailymotion or vimeo ...
struct WebEmbedView: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.scrollView.isScrollEnabled = false
        webView.configuration.allowsInlineMediaPlayback = true
        webView.configuration.mediaTypesRequiringUserActionForPlayback = []
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.load(URLRequest(url: url))
    }
}
