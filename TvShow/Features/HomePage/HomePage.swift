//
//  HomePage.swift
//  TvShow
//
//  Created by Naomie Mimouni on 17/09/2025.
//

import SwiftUI

struct HomePage: View {
    @StateObject var vm = HomePageVM(service : TMDBService.shared)
    @ObservedObject private var favorites = FavoritesManager.shared
    
    @State var activeModal : ModalType? = nil
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Popular TV Shows").font(.title2)
                    HorizontalList(items: vm.tvShows)
                    
                    Text("Popular Movies").font(.title2)
                    HorizontalList(items: vm.movies)
                }
                .padding()
            }
            .navigationTitle("Discover")
        
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button {
                        activeModal = .search
                    } label: {
                        Image(systemName: "magnifyingglass")
                    }.accessibilityIdentifier("SearchButton")
                    
                    Button {
                        activeModal = .showFavorites
                       
                    } label: {
                        Image(systemName: activeModal == .showFavorites  ? "heart.fill" : "heart")
                    }.accessibilityIdentifier("FavoritesButton")
                }
            }
            .sheet(item: $activeModal) { activeModal in
                switch activeModal {
                case .search : SearchModalView()
                case .showFavorites :
                    FavoritesModalView()
                }
                    
            }
            .task { await vm.fetchContent() }
        }
    }
    func favoriteTVShows() -> [Media] {
        vm.tvShows.filter { favorites.isFavorite(id: $0.id) }
    }

    func favoriteMovies() -> [Media] {
        vm.movies.filter { favorites.isFavorite(id: $0.id) }
    }
}
@ViewBuilder
func HorizontalList(items : [Media]) -> some View {
    ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 12) {
            ForEach(items, id: \.id) { item in
                NavigationLink(destination: DetailsView(mediaItem: item)) {
                    
                    MediaCard(item: item, cardWidth: 150)
                    
                }
                
            } .padding(.bottom,5)
        }
    }
}

#Preview {
    HomePage()
}

enum ModalType: String ,Identifiable{
    case search
    case showFavorites
    
    var id: String { rawValue }
}
