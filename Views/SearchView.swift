import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = GameViewModel()
    @State private var searchText = ""
    @State private var selectedGame: Game?
    
    var favoritesStore: FavoritesStore
    
    var body: some View {
        VStack {
            TextField("Search for games by title", text: $searchText)
                .textFieldStyle(.bordered)
                .padding()
            Button("Search", systemImage: "magnifyingglass") {
                Task {
                    if !searchText.isEmpty {
                        await viewModel.searchGames(query: searchText)
                    } else {
                        await viewModel.fetchGames(body: "sort rating desc;")
                    }
                }
            }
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
            .sheet(item: $selectedGame) { game in
                GameCardView(game: game, favoritesStore: favoritesStore)
            }
            Spacer()
        }
    }
}

#Preview {
    SearchView(favoritesStore: FavoritesStore())
}
