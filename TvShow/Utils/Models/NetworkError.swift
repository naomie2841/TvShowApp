//
//  NetworkError.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import Foundation

enum NetworkError: Error {
    case noInternetConnection
    case serverError
    case decodingError
    case unknown
}

extension NetworkError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .noInternetConnection:
            return "No Internet connection"
        case .serverError:
            return "Server error occurred"
        case .decodingError:
            return "Failed to decode response"
        case .unknown:
            return "An unknown error occurred"
        }
    }
}
