//
//  TMDBService.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//


import Foundation


final class TMDBService: TMDBServiceProtocol {
    static let shared = TMDBService()
    private let apiService: ApiService
    
    init(apiService: ApiService = .shared) {
        self.apiService = apiService
    }
    
    // MARK: - Fetch popular movies
    func fetchMovies() async throws -> [Media] {
        let response: ResponseRecords<Movie> = try await apiService.request(.fetchMovies,
            responseModel: ResponseRecords<Movie>.self
        )
        return response.results.map { $0.asMedia }
    }
    
    // MARK: - Fetch popular TV shows
    func fetchTVShows() async throws -> [Media] {
        let response: ResponseRecords<TVShow> = try await apiService.request(.fetchTVShows,
            responseModel: ResponseRecords<TVShow>.self
        )
        return response.results.map { $0.asMedia }
    }
    
    // MARK: - Search movies
    func searchMovies(query: String) async throws -> [Media] {
        let response: ResponseRecords<Movie> = try await apiService.request(.searchMovies(query: query),
            responseModel: ResponseRecords<Movie>.self)
        return response.results.map { $0.asMedia }
    }
    
    // MARK: - Search TV shows
    func searchTVShows(query: String) async throws -> [Media] {
        let response: ResponseRecords<TVShow> = try await apiService.request(.searchTVShows(query: query),responseModel: ResponseRecords<TVShow>.self
        )
        return response.results.map { $0.asMedia }
    }
    
    // MARK: - Get videos From Movie
    func getVideosFromMovie(id: Int) async throws -> [Video] {
        let response: ResponseRecords<Video> = try await apiService.request(.getVideosFromMovie(id: id),responseModel: ResponseRecords<Video>.self
        )
        return response.results ?? []
    }
    
    // MARK: - Get videos From TV
    func getVideosFromTV(id: Int) async throws -> [Video] {
        let response: ResponseRecords<Video> = try await apiService.request(.getVideosFromTV(id: id),responseModel: ResponseRecords<Video>.self
        )
        return response.results ?? []
    }
    
   
}
