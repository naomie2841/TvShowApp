//
//  TMDBApi.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//

import Foundation


enum APICall {
    case fetchMovies
    case fetchTVShows
    case searchMovies(query: String)
    case searchTVShows(query: String)
    case getVideosFromMovie(id: Int)
    case getVideosFromTV(id: Int)
   
    func urlRequest(baseURL: URL, headers: [String: String]) -> URLRequest? {
        var url: URL
        var request: URLRequest
        
        switch self {
        case .fetchMovies:
            url = baseURL.appendingPathComponent("/discover/movie")
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
//            components?.queryItems = [URLQueryItem(name: "page", value: "\(page)")]
            guard let finalURL = components?.url else { return nil }
            request = URLRequest(url: finalURL)
            request.httpMethod = "GET"
            
        case .fetchTVShows:
            url = baseURL.appendingPathComponent("/discover/tv")
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
//            components?.queryItems = [URLQueryItem(name: "page", value: "\(page)")]
            guard let finalURL = components?.url else { return nil }
            request = URLRequest(url: finalURL)
            request.httpMethod = "GET"
            
        case .searchMovies(let query):
            url = baseURL.appendingPathComponent("/search/movie")
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
            components?.queryItems = [URLQueryItem(name: "query", value: "\(query)")]
            guard let finalURL = components?.url else { return nil }
            request = URLRequest(url: finalURL)
            request.httpMethod = "GET"
        
            
        case .searchTVShows(let query):
            url = baseURL.appendingPathComponent("/search/tv")
            var components = URLComponents(url: url, resolvingAgainstBaseURL: false)
            components?.queryItems = [URLQueryItem(name: "query", value: "\(query)")]
            guard let finalURL = components?.url else { return nil }
            request = URLRequest(url: finalURL)
            request.httpMethod = "GET"
            
        case .getVideosFromMovie(let id):
            url = baseURL.appendingPathComponent("movie/\(id)/videos")
            request = URLRequest(url: url)
            request.httpMethod = "GET"
            
        case .getVideosFromTV(let id):
            url = baseURL.appendingPathComponent("tv/\(id)/videos")
            request = URLRequest(url: url)
            request.httpMethod = "GET"
            
        }
        
        headers.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        return request
    }
}

