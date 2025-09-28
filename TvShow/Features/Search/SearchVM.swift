//
//  Untitled.swift
//  TvShow
//
//  Created by Naomie Mimouni on 21/09/2025.
//
import SwiftUI
import Combine

@MainActor
final class SearchVM: ObservableObject {
    // MARK: - Input
    @Published var query: String = ""
    @Published var selectedType: MediaType? = nil
    
    // MARK: - Output
    @Published private(set) var results: [Media] = []
    @Published private(set) var isLoading = false
    @Published private(set) var error: String?
    
    private var cancellables = Set<AnyCancellable>()
    private let service: TMDBServiceProtocol
    
    init(service: TMDBServiceProtocol ) {
        self.service = ServiceHelper.resolveTMDBService(passedService: service)
        setupBindings()
    }
    
    private func setupBindings() {
        // Combine query + selectedType
        Publishers.CombineLatest($query, $selectedType)
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .removeDuplicates { lhs, rhs in
                lhs.0 == rhs.0 && lhs.1 == rhs.1
            }
            .filter { query, _ in query.count >= 3 }
            .sink { [weak self] query, type in
                Task { await self?.search(query: query, type: type) }
            }
            .store(in: &cancellables)
    }
    
    public func search(query: String, type: MediaType?) async {
        isLoading = true
        error = nil
        
        do {
            switch type {
            case .movie:
                results = try await service.searchMovies(query: query)
            case .tvShow:
                results = try await service.searchTVShows(query: query)
            default:
                async let movies = service.searchMovies(query: query)
                async let tv = service.searchTVShows(query: query)
                results = try await movies + tv
            }
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
}
