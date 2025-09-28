//
//  TmdbServiceProtocl.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//

import Foundation

protocol TMDBServiceProtocol {
    func fetchMovies() async throws -> [Media]
    func fetchTVShows() async throws -> [Media]
    func searchMovies(query: String) async throws -> [Media]
    func searchTVShows(query: String) async throws -> [Media]
    func getVideosFromMovie(id: Int) async throws -> [Video]
    func getVideosFromTV(id: Int) async throws -> [Video]
   
    
}
