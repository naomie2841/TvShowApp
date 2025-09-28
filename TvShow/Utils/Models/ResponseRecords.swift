//
//  GeneralResponse.swift
//  TvShow
//
//  Created by Naomie Mimouni on 17/09/2025.
//

struct ResponseRecords<T: Decodable>: Decodable {
    var page: Int?
    var results: [T]
    var totalPages: Int?
    var totalResults: Int?

    enum CodingKeys: String, CodingKey {
        case page, results
        case totalPages = "total_pages"
        case totalResults = "total_results"
    }
}

