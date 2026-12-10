import SwiftUI

struct ContentView: View {
    @State private var favoritesStore = FavoritesStore()
    
    var body: some View {
        TabView {
            // 1. Home Page View
            Tab("Browse", systemImage: "gamecontroller") {
                BrowseView(favoritesStore: favoritesStore)
            }
            Tab("Favorites", systemImage: "heart") {
                FavoritesView(favoritesStore: favoritesStore)
            }
            Tab("Search", systemImage: "magnifyingglass") {
                SearchView(favoritesStore: favoritesStore)
            }
            Tab("Settings", systemImage: "gear") {
                SettingsView(favoritesStore: favoritesStore)
            }
        }
    }
}

#Preview {
    ContentView()
}
