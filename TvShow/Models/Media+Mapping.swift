//
//  Media.swift
//  TvShow
//
//  Created by Naomie Mimouni on 17/09/2025.
//
import Foundation


// Enum to differentiate between movie and TV show
enum MediaType: String, Codable {
    case movie
    case tvShow
}

// Generic media model for both movies and TV shows
struct Media: Identifiable ,Codable{
    var id: Int
    var title: String?
    var originalTitle: String?
    var overview: String?
    var posterPath: String?
    var backdropPath: String?
    var voteAverage: Double?
    var voteCount: Int?
    var releaseDate: String?
    var mediaType: MediaType
}

// MARK: - Mapping extensions

extension TVShow {
    var asMedia: Media {
        Media(
            id: id ?? -1,
            title: name,
            originalTitle: originalName,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            voteAverage: voteAverage,
            voteCount: voteCount,
            releaseDate: firstAirDate,
            mediaType: .tvShow
        )
    }
}

extension Movie {
    var asMedia: Media {
        Media(
            id: id ?? -1,
            title: title,
            originalTitle: originalTitle,
            overview: overview,
            posterPath: posterPath,
            backdropPath: backdropPath,
            voteAverage: voteAverage,
            voteCount: voteCount,
            releaseDate: releaseDate,
            mediaType: .movie
        )
    }
    
}

extension Media {
    var shareItem: MediaShareItem {
        MediaShareItem(
            title: self.title ?? self.originalTitle ?? "Titre inconnu",
            description: self.overview ?? "Pas de description",
            rating: self.voteAverage
        )
    }
}
