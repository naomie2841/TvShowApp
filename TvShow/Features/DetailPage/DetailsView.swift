import SwiftUI

struct DetailsView: View {
    @StateObject var vm = DetailsVM()
    @ObservedObject private var favorites = FavoritesManager.shared
    
    let mediaItem: Media
    @State private var showShareSheet = false
    @State private var isExpanded: Bool = false
    
    var body: some View {
        GeometryReader { geo in
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    backdropHeader
                        .padding(.horizontal,10)
                        .frame(height: max(geo.size.height * 0.35, 260))
                        .clipped()
                    
                    overviewSection
                        .padding(.horizontal)
                    
                    if let video = vm.videos?.filter({ $0.type?.lowercased() == "trailer" }).first{
                        VideoPlayerView(video: video)
                            .accessibilityIdentifier("VideoPlayer_\(mediaItem.id)")
                    }
                    
                    Spacer(minLength: 40)
                }
            }
            .background(
                RemoteImageView(pathString: mediaItem.backdropPath,size : "w780", displayFallBack : false)
                .overlay(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.black.opacity(0.0), Color.black.opacity(0.55)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .ignoresSafeArea(.all)
            )
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await vm.loadVideos(media: mediaItem)
            }
            .accessibilityIdentifier("DetailsView")
        }
    }
    
    // MARK: - Backdrop + Poster + Title
    private var backdropHeader: some View {
        HStack(alignment: .center, spacing: 16) {
            RemoteImageView(pathString: mediaItem.posterPath)
                .accessibilityIdentifier("Poster_\(mediaItem.id)")
            
            VStack(alignment: .leading, spacing: 8) {
                Text(mediaItem.title ?? mediaItem.originalTitle ?? "Unknown title")
                    .font(.title2).bold()
                    .lineLimit(2)
                    .shadow(radius: 2)
                    .accessibilityIdentifier("Title_\(mediaItem.id)")
                
                HStack(spacing: 8) {
                    if let release = mediaItem.releaseDate {
                        Text(release.prefix(4))
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .accessibilityIdentifier("ReleaseYear_\(mediaItem.id)")
                    }
                    
                    Text("•")
                        .foregroundStyle(.secondary)
                    
                    Text(mediaItem.mediaType == .movie ? "Movie" : "TV Show")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("MediaType_\(mediaItem.id)")
                    
                    if let rating = mediaItem.voteAverage {
                        RatingView(voteAverage: rating)
                            .accessibilityIdentifier("Rating_\(mediaItem.id)")
                    }
                }
                actionButtons
            }
            .foregroundColor(.white)
            .padding(.bottom, 16)
            
            Spacer()
        }
    }
    
    // MARK: - Main Card avec overview tronqué
    private var mainCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(mediaItem.overview ?? "No description")
                .lineLimit(isExpanded ? nil : 4)
                .font(.body)
                .foregroundColor(.primary)
                .animation(.easeInOut, value: isExpanded)
                .accessibilityIdentifier("OverviewText_\(mediaItem.id)")
            
            Button(action: { withAnimation { isExpanded.toggle() } }) {
                Text(isExpanded ? "View less" : "View More")
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.accentColor)
            }
            .accessibilityIdentifier("ReadMoreButton_\(mediaItem.id)")
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 6)
        )
    }
    
    // MARK: - Action Button
    private var actionButtons: some View {
        VStack(alignment : .center, spacing: 12) {
            Button(action: { self.showShareSheet.toggle() }) {
                Text("Share")
                Image(systemName: "square.and.arrow.up")
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(Color.black.opacity(0.7))
            .overlay(Capsule().stroke(Color.orange, lineWidth: 2))
            .clipShape(Capsule())
            .sheet(isPresented: $showShareSheet) {
                ShareSheet(items: [mediaItem.shareItem.shareText])
            }
            .accessibilityIdentifier("ShareButton_\(mediaItem.id)")
            
            Button(action: {
                if favorites.isFavorite(id: mediaItem.id){
                    favorites.remove(id: mediaItem.id)
                }
                else{
                    favorites.add(mediaItem)
                }}) {
                HStack(){
                    Text("\(favorites.isFavorite(id: mediaItem.id) ? "Remove" : "Add") from Favorites" )
                       
                }
                .padding(10)
                .background(Color.black.opacity(0.7))
                        .overlay(Capsule().stroke(Color.orange, lineWidth: 2))
                        .clipShape(Capsule())
                
            }
            .accessibilityIdentifier("FavoriteButton_\(mediaItem.id)")
        }
    }
    
    // MARK: - Overview
    private var overviewSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Overview")
                .font(.headline)
                .accessibilityIdentifier("OverviewLabel_\(mediaItem.id)")
            
            Text(mediaItem.overview ?? "No overview available")
                .font(.body)
                .foregroundColor(.white)
                .accessibilityIdentifier("OverviewText_\(mediaItem.id)")
        }
        .foregroundColor(.white)
    }
}
