//
//  HomePageVM.swift
//  TvShow
//
//  Created by Naomie Mimouni on 17/09/2025.
//
import Foundation
import SwiftUI


@MainActor
final class HomePageVM: ObservableObject {
    @Published var movies: [Media] = []
    @Published var tvShows: [Media] = []
    @Published var errorMessage: String?

    private let service: TMDBServiceProtocol

    init(service: TMDBServiceProtocol = TMDBService.shared) {
        self.service = ServiceHelper.resolveTMDBService(passedService: service)
    }

    func fetchContent() async {
        do {
            self.movies = try await service.fetchMovies()
            self.tvShows = try await service.fetchTVShows()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
   
}
