//
//  ShareItem.swift
//  TvShow
//
//  Created by Naomie Mimouni on 25/09/2025.
//

import SwiftUI

struct MediaShareItem {
    let title: String
    let description: String
    let rating: Double?
    
    /// Retourne le texte prêt à partager
    var shareText: String {
        var text = title
        if let rating = rating {
            text += " ⭐️ \(String(format: "%.1f", rating))/10"
        }
        text += "\n\n\(description)"
        return text
    }
}
