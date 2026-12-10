import SwiftUI

struct GameCardView: View {
    let game: Game
    var favoritesStore: FavoritesStore
    
    private var isFavorite: Bool {
        favoritesStore.favoriteIds.contains(game.id)
    }
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            VStack {
                Button("Close", systemImage: "xmark.circle.fill") {
                    dismiss()
                }
                .padding()
                Button(isFavorite ? "Remove from Favorites" : "Add to Favorites", systemImage: isFavorite ? "heart.fill" : "heart") {
                    favoritesStore.toggleFavorite(game.id)
                    print(favoritesStore.gameIds)
                }
                .contentTransition(.symbolEffect(.replace))
//                .frame(maxWidth: .infinity, alignment: .trailing)
//                .labelStyle(.iconOnly)
                Text(game.name)
                    .font(.title)
                    .padding()
                if let gameCover = game.cover {
                    if let coverURL = gameCover.imageURL {
                        AsyncImage(url: coverURL)
                            .scaledToFit()
                            .frame(width: 264, height: 374)
                    } else {
                        Text("No Cover Exists")
                    }
                } else {
                    Image(systemName: "clock")
                }
                if let genres = game.genres {
                    Text("Genres: " + genres.map(\.name).joined(separator: ","))
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                }
                if let platforms = game.platforms {
                    Text("Platforms: " + platforms.map(\.name).joined(separator: ","))
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding([.horizontal, .bottom])
                }
                if let summary = game.summary {
                    Text("Summary: ")
                        .font(.title2)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.leading)
                    Text(summary)
                        .padding(.leading)
                }
                Text("Screenshots:")
                    .font(.title2)
                    .padding(.top)
//                if let screenshots = game.screenshots {
//                    if let firstScreenshot = screenshots.first {
//                        if let screenshot_url = firstScreenshot.imageURL {
//                            AsyncImage(url: screenshot_url)
//                        }
//                    }
//                }
                if let screenshots = game.screenshots, !screenshots.isEmpty {
                    ForEach(screenshots, id: \.id) { screenshot in
                        AsyncImage(url: screenshot.imageURL) { image in
                            image
                                .image?.resizable()
                                .scaledToFit()
                        }
                    }
                } else {
                    Text("No Screenshots Found")
                }
                Spacer()
            }
        }
    }
}

#Preview {
    SearchView(favoritesStore: FavoritesStore())
}
