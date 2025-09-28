//
//  TMDBServiceMock.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//

import Foundation

@MainActor
final class TMDBServiceMock: TMDBServiceProtocol {
    static let shared = TMDBServiceMock()
    
    var shouldThrowError = false
    var errorToThrow: Error = NetworkError.unknown
    
    func fetchMovies() async throws -> [Media] {
        if shouldThrowError { throw errorToThrow }
        return MockData.mockMovies
    }
    
    func fetchTVShows() async throws -> [Media] {
        if shouldThrowError { throw errorToThrow }
        return MockData.mockTVShows
    }
    
    func searchMovies(query: String) async throws -> [Media] {
        if shouldThrowError { throw errorToThrow }
        return MockData.mockMovies.filter { $0.title?.lowercased().contains(query.lowercased()) ?? false }
    }
    
    func searchTVShows(query: String) async throws -> [Media] {
        if shouldThrowError { throw errorToThrow }
        return MockData.mockTVShows.filter { $0.title?.lowercased().contains(query.lowercased()) ?? false }
    }
    
    func getVideosFromMovie(id: Int) async throws -> [Video] {
        if shouldThrowError { throw errorToThrow }
        return MockData.videos
    }
    
    func getVideosFromTV(id: Int) async throws -> [Video] {
        if shouldThrowError { throw errorToThrow }
        return MockData.videos
    }
}
