//
//  DetailPageVM.swift
//  TvShow
//
//  Created by Naomie Mimouni on 21/09/2025.
//

import SwiftUI


@MainActor
final class DetailsVM: ObservableObject {
    @Published var details: Media? =  nil
    @Published var isLoading = false
    @Published var videos : [Video]? = nil
    
    private let service: TMDBServiceProtocol

    init(service: TMDBServiceProtocol = TMDBService.shared) {
        self.service = ServiceHelper.resolveTMDBService(passedService: service)
    }
    
    func loadVideos(media: Media) async {
        isLoading = true
        defer { isLoading = false }
        do {
            switch media.mediaType {
                case .movie :
                    self.videos = try await service.getVideosFromMovie(id: media.id )
                case .tvShow :
                    self.videos = try await service.getVideosFromTV(id: media.id )
            }

        } catch {
            //self.errorMessage = error.localizedDescription
        }
    }
}
