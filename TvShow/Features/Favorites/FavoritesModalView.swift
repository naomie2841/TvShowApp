//
//  FavoritesSheet.swift
//  TvShow
//
//  Created by Naomie Mimouni on 25/09/2025.
//

import SwiftUI

struct FavoritesModalView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject private var favorites = FavoritesManager.shared
    
    @State private var selectedType: MediaType? = nil // nil = All
    
    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    var body: some View {
        NavigationStack{
            VStack {
                // Picker pour filtrer le type
                Picker("Type", selection: $selectedType) {
                    Text("All").tag(MediaType?.none)
                    Text("Movies").tag(MediaType?.some(.movie))
                    Text("TV Shows").tag(MediaType?.some(.tvShow))
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 15) {
                        ForEach(filteredFavorites()) { media in
                            NavigationLink(destination: DetailsView(mediaItem: media)) {
                                MediaCard(item: media)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                }
            }
            .navigationTitle("Favorites")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Close") { dismiss() }
                }
            }
           
        }
    }
    
    // MARK: - Filtering
    private func filteredFavorites() -> [Media] {
        var items: [Media] = favorites.getAll()
        
        switch selectedType {
            case .movie:
                items = items.filter { $0.mediaType == .movie}
            case .tvShow:
                items = items.filter { $0.mediaType == .tvShow}
            case .none:
                 break
        }
        
        return items
    }
}
