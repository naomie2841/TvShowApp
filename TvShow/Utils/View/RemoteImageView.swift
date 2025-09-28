import SwiftUI
import Kingfisher

struct RemoteImageView: View {
    let pathString: String?
    var url: URL?
    var size: String? = "w220_and_h330_face"
    var displayFallBack : Bool = true
   
    
    // One day cache
    private let cache: ImageCache = {
        let c = ImageCache(name: "oneDayCache")
        c.memoryStorage.config.expiration = .seconds(60*60*24)
        c.diskStorage.config.expiration = .seconds(60*60*24)
        return c
    }()
    
    init(pathString: String?, url: URL? = nil, size: String? = "w220_and_h330_face",displayFallBack : Bool = true) {
        self.pathString = pathString
        self.size = size
        self.url = url ?? ImageHelper.imageURL(path: pathString, size: size ?? "w220_and_h330_face")
        self.displayFallBack = displayFallBack
    }
    
    var body: some View {
        ZStack {
            if let url = url {
                kfImageView(url: url)
            } else {
                fallbackImage
            }
        }
        .clipped()
    }
    
    // MARK: - KFImage Subview
    @ViewBuilder
    private func kfImageView(url: URL) -> some View {
        
        KFImage(url)
            .placeholder { ProgressView() }
            .cacheMemoryOnly(false)
            .cacheOriginalImage()
            .targetCache(cache)
            .onFailure { error in
                print("❌ Kingfisher error:", error)
            }
            .resizable()
            .scaledToFill()
        
    }
    
    // MARK: - Fallback Image
    private var fallbackImage: some View {
        Image(systemName: "photo")
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .foregroundColor(.gray)
            .aspectRatio(0.66, contentMode: .fit)
            .opacity(displayFallBack ? 1 : 0)
        
        
    }
}
