import Foundation

/// FavoritesManager: a small, testable manager that persists favorites to UserDefaults.
/// - Persistence format: JSON encoded array of `Media` stored under `favorites_v1`.
final class FavoritesManager: ObservableObject {
    public static let shared = FavoritesManager()
    
    private let defaultsKey = "favorites_v1"
    @Published var cache: [Media] = []
    
    public init() {
        loadFromDefaults()
    }
    
    /// Returns the current favorites
    public func getAll() -> [Media] {
        return cache
    }
    
    /// Check whether an item is favorited by id
    public func isFavorite(id: Int) -> Bool {
        return cache.contains { $0.id == id }
    }
    
    /// Add a favorite (duplicates are ignored)
    @discardableResult
    public func add(_ item: Media) -> Bool {
        guard !cache.contains(where: { $0.id == item.id }) else { return false }
        cache.append(item)
        saveToDefaults()
        return true
    }
    
    /// Remove a favorite by id
    @discardableResult
    public func remove(id: Int) -> Bool {
        guard let idx = cache.firstIndex(where: { $0.id == id }) else { return false }
        cache.remove(at: idx)
        saveToDefaults()
        return true
    }
    
    // MARK: - Persistence
    
    private func loadFromDefaults() {
        guard let data = UserDefaults.standard.data(forKey: defaultsKey) else {
            cache = []
            return
        }
        
        do {
            let decoded = try JSONDecoder().decode([Media].self, from: data)
            cache = decoded
        } catch {
            // Decoding failed — reset to empty to avoid crashes.
            print("FavoritesManager: failed to decode favorites, clearing. Error: \(error)")
            cache = []
        }
    }
    
    private func saveToDefaults() {
        do {
            let data = try JSONEncoder().encode(cache)
            UserDefaults.standard.set(data, forKey: defaultsKey)
        } catch {
            print("FavoritesManager: failed to encode favorites: \(error)")
        }
    }
    
    // MARK: - Helpers for tests
#if DEBUG
    /// Clear all favorites (test helper)
    public func clearAll() {
        cache.removeAll()
        UserDefaults.standard.removeObject(forKey: defaultsKey)
        
    }
#endif
}
