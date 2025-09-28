//
//  VideoProvider.swift
//  TvShow
//
//  Created by Naomie Mimouni on 22/09/2025.
//
import SwiftUI

enum VideoProvider: String {
    case youtube = "youtube"
    case direct
    
    init(site: String) {
        self = VideoProvider(rawValue: site.lowercased() ) ?? .direct
    }
    
    func embedURL(for key: String) -> URL? {
        switch self {
        case .youtube:
            return URL(string: "https://www.youtube.com/embed/\(key)")
        case .direct:
            return URL(string: key) // key est déjà une URL
        }
    }
}
