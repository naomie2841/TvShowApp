//
//  TMDBRequest.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//

import Foundation

final class ApiService {
    static let shared = ApiService()
    
    private let baseURL = URL(string: "https://api.themoviedb.org/3")!
    private let token = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjNmVlODcxMmI5YjkyOTIyMWNhMTY1NmIwMDVkNDUyZSIsIm5iZiI6MTc1ODA5NzYwNy45ODU5OTk4LCJzdWIiOiI2OGNhNzBjNzAxNDExMjE3YTc2ODM0M2IiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.u9PJcXECJHZVchboM0LEBbhIpopJ5jcX_6jfDEiVD88"
    
    private var defaultHeaders: [String: String] {
        [
            "Authorization": "Bearer \(token)",
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]
    }
    
    private init() {}
    
    // Fonction générique pour faire un fetch
    func request<T: Decodable>(_ endpoint: APICall, responseModel: T.Type) async throws -> T {
        guard let urlRequest = endpoint.urlRequest(baseURL: baseURL, headers: defaultHeaders) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    }
}
