////
////  MediaCard.swift
////  TvShow
////
////  Created by Naomie Mimouni on 18/09/2025.
////

import SwiftUI

struct MediaCard: View {
    @ObservedObject private var favorites = FavoritesManager.shared
    
    var item: Media
    var imageRatio: CGFloat = 0.66
    var titleHeight: CGFloat = 40
    var cornerRadius: CGFloat = 12
    var badgeOffsetY: CGFloat = 20
    var cardWidth: CGFloat? = nil

    var body: some View {
        VStack(spacing: 6) {
            ZStack(alignment: .bottomLeading) {
                RemoteImageView(pathString: item.posterPath)
                    .frame(height: calculatedImageHeight)
                    .frame(maxWidth: .infinity)
                    .clipped()
                    .clipShape(
                        .rect(
                            topLeadingRadius: cornerRadius,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 0,
                            topTrailingRadius: cornerRadius
                        )
                    ).overlay(alignment: .topTrailing) {
                        favoriteButton
                            .frame(width: 44, height: 44)
                            .padding(10)
                    }
               
                RatingView(voteAverage: item.voteAverage ?? 0)
                    .padding(6)
                    .foregroundColor(.white)
                    .offset(y: badgeOffsetY)
                    .scaleEffect(0.95)
            }
            
            Text(item.title ?? "")
                .font(.subheadline)
                .bold()
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, minHeight: titleHeight, alignment: .leading)
                .padding([.horizontal, .bottom], 8)
        }.accessibilityIdentifier("MediaCard_\(item.id)")
           
        .background(
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(Color(.systemBackground))
                .shadow(radius: 3)
        )
        .frame(width: cardWidth)
        .fixedSize(horizontal: false, vertical: true)
    }
    
  
    private var calculatedImageHeight: CGFloat {
        if let width = cardWidth {
            return width / imageRatio
        } else {
            return UIScreen.main.bounds.width / 2 * imageRatio
        }
    }
    private var favoriteButton: some View {
        Button(action: {
            if  !favorites.isFavorite(id: item.id) {
                favorites.add(item)
            }
            else{
                favorites.remove(id:item.id)
            }
            
        }) {
            Image(systemName: favorites.isFavorite(id: item.id) ? "heart.fill" : "heart")
                .foregroundColor(.white)
                .font(.title2)
        }.accessibilityIdentifier("FavoriteButton_\(item.id)")
    }
    
    
}

