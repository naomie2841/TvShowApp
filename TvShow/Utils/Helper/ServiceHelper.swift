//
//  ServiceHelper.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

// ServiceHelper.swift
import Foundation

@MainActor
struct ServiceHelper {
  static func resolveTMDBService(passedService: TMDBServiceProtocol ) -> TMDBServiceProtocol {
        // Priorité au mock si USE_MOCK=1
        if ProcessInfo.processInfo.environment["USE_MOCK"] == "1" {
            return TMDBServiceMock.shared
        } else {
            return passedService
        }
    }
}
