import Foundation
import SwiftUI

@Observable
class FavoritesStore {
    private let key = "favorites"
    private(set) var favoriteIds: Set<Int> = []
    
    var gameIds: [Int] {
        didSet {
            UserDefaults.standard.set(gameIds, forKey: key)
        }
    }
    
    init() {
        self.gameIds = UserDefaults.standard.array(forKey: key) as? [Int] ?? []
        self.favoriteIds = Set(gameIds)
    }
    
    func toggleFavorite(_ id: Int) {
        if favoriteIds.contains(id) {
            favoriteIds.remove(id)
        } else {
            favoriteIds.insert(id)
        }
        gameIds = Array(favoriteIds)
        print(gameIds)
        UserDefaults.standard.set(Array(favoriteIds), forKey: key)
    }
    
    func eraseFavorites() {
        gameIds.removeAll()
        favoriteIds.removeAll()
        UserDefaults.standard.set([], forKey: key)
    }
}
