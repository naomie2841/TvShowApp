//
//  MockData.swift
//  TvShow
//
//  Created by Naomie Mimouni on 22/09/2025.
//

final class MockData {
    // MARK: - Mock Movies
    private static let initialsMovies : [Media] = [
        Media(
            id: 1,
            title: "War of the Worlds",
            originalTitle: "Mock Movie Original",
            overview: "Will Radford is a top analyst for Homeland Security who tracks potential threats through a mass surveillance program, until one day an attack by an unknown entity leads him to question whether the government is hiding something from him... and from the rest of the world.",
            posterPath: "/yvirUYrva23IudARHn3mMGVxWqM.jpg",
            backdropPath: "/mockBackdrop.jpg",
            voteAverage: 4.0,
            voteCount: 1000,
            releaseDate: "2025-09-17",
            mediaType: .movie
        ),
        Media(
            id: 2,
            title: "Weapons",
            originalTitle: "Mock Movie Original",
            overview: "When all but one child from the same class mysteriously vanish on the same night at exactly the same time, a community is left questioning who or what is behind their disappearance.",
            posterPath: "/cpf7vsRZ0MYRQcnLWteD5jK9ymT.jpg",
            backdropPath: "/mockBackdrop.jpg",
            voteAverage: 7.0,
            voteCount: 1000,
            releaseDate: "2025-09-17",
            mediaType: .movie
        ),
        Media(
            id: 3,
            title: "Get Fast",
            originalTitle: "Get Fast",
            overview: "When The Thief’s partner is kidnapped after stealing millions in cash from a merciless drug lord named Nushi, he reluctantly teams up with an angst-ridden orphan to rescue him. Nushi enlists her most trusted hitman, The Cowboy, a lovable charmer who’s quick with his guns, to track down the Thief. Guns, cars, and explosions will give the newfound partners a head start, but how long will they be able to keep it up?",
            posterPath: "/2MZBpW0bfQNJdWPCDM7OZetem1L.jpg",
            backdropPath: "/mockBackdrop.jpg",
            voteAverage: 1.0,
            voteCount: 1000,
            releaseDate: "2025-09-17",
            mediaType: .movie
        )
    ]
    
    private  static let initialsTvShow = [
        Media(
            id: 101,
            title: "Wednesday",
            originalTitle: "Wednesday",
            overview: "This is a mock TV show overview",
            posterPath: "/36xXlhEpQqVVPuiZhfoQuaY4OlA.jpg",
            backdropPath: "/mockTVBackdrop.jpg",
            voteAverage: 9.0,
            voteCount: 500,
            releaseDate: "2025-09-17",
            mediaType: .tvShow
        ),
        Media(
            id: 102,
            title: "Alien: Earth",
            originalTitle: "Alien: Earth",
            overview: "This is a mock TV show overview",
            posterPath: "/yueXS3q8BtoWekcHOATFHicLl3e.jpg",
            backdropPath: "/mockTVBackdrop.jpg",
            voteAverage: 8.0,
            voteCount: 500,
            releaseDate: "2025-09-17",
            mediaType: .tvShow
        ),
        Media(
            id: 103,
            title: "The Rookie",
            originalTitle: "The Rookie",
            overview: "This is a mock TV show overview",
            posterPath: "/bL1mwXDnH5fCxqc4S2n40hoVyoe.jpg",
            backdropPath: "/mockTVBackdrop.jpg",
            voteAverage: 5.0,
            voteCount: 500,
            releaseDate: "2025-09-17",
            mediaType: .tvShow
        )
    ]
    // MARK: - Mock TV Shows
    
    
    private static let initialsVideos = [
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "Shinobu vs Doma Trailer [Subtitled]",
            key: "juD6zgap4-I",
            site: "YouTube",
            size: 1080,
            type: "Trailer",
            official: true,
            publishedAt: "2025-09-12T20:58:37.000Z",
            id: "68c4c8297e11cdc6530ec715"
        ),
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "VS TRAILER 3 [Subtitled]",
            key: "M5daTTJKT3s",
            site: "YouTube",
            size: 1080,
            type: "Trailer",
            official: true,
            publishedAt: "2025-09-12T15:00:49.000Z",
            id: "68c4bdf8aa6f18600566fa5b"
        ),
        Video(
            iso639_1: "en",
            iso3166_1: "US",
            name: "English Dub - Behind the Scenes",
            key: "DitPK3bfFOI",
            site: "YouTube",
            size: 1080,
            type: "Behind the Scenes",
            official: true,
            publishedAt: "2025-09-10T23:22:07.000Z",
            id: "68c36bf0682941f0c924890f"
        )
    ]
    
    static var mockTVShows: [Media] = initialsTvShow
    static var videos: [Video] = initialsVideos
    static var mockMovies: [Media] = initialsMovies
    
    
    public static func reset() {
        mockMovies = initialsMovies
        mockTVShows = initialsTvShow
        videos = initialsVideos
    }
}

