import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = GameViewModel()
    @State private var selectedGame: Game?
    var favoritesStore: FavoritesStore
    
    var body: some View {
        VStack {
            if favoritesStore.gameIds.isEmpty {
                Text("This page will display all of your favorited games. Add some!")
            } else {
                Text("Favorites")
                    .font(.title)
                List {
                    ForEach(viewModel.games) { game in
                        VStack {
                            Text(game.name)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 264, height: 374)
                                    }
                                } else {
                                    Text("No Cover Exists")
                                }
                            } else {
                                Image(systemName: "clock")
                            }
                            Button("View") {
                                selectedGame = game
                            }
                        }
                    }
                }
                .task(id: favoritesStore.gameIds) {
                    // Convert list of ids to list of games
                    let query = "where id = (" + favoritesStore.gameIds.map(String.init).joined(separator: ",") + ");"
                    await viewModel.fetchGames(body: query)
                }
            }
        }
        .sheet(item: $selectedGame) { game in
            GameCardView(game: game, favoritesStore: favoritesStore)
        }
    }
}

#Preview {
    FavoritesView(favoritesStore: FavoritesStore())
}
