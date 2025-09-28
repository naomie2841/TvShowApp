//
//  ImageHelper.swift
//  TvShow
//
//  Created by Naomie Mimouni on 22/09/2025.
//
import SwiftUI



class ImageHelper{
    // Helper: construit l’URL image TMDB (par ex.)
    public static func imageURL(path: String?, size: String = "w500") -> URL? {
        guard let path = path else { return nil }
        return URL(string: "https://media.themoviedb.org/t/p/\(size)\(path)")
    }
}

