import SwiftUI

struct BrowseView: View {
    @StateObject private var viewModel = GameViewModel()
    @State private var games: [Game] = []
    @State private var selectedGame: Game?
    @State private var hasLoaded = false
    @State private var adventureGames: [Game] = []
    @State private var rpgGames: [Game] = []
    @State private var simGames: [Game] = []
    @State private var indieGames: [Game] = []
    @State private var platformerGames: [Game] = []
    
    var favoritesStore: FavoritesStore

    var body: some View {
        ScrollView {
            Text("Trending Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
                .task {
                    guard !hasLoaded else { return }
                    hasLoaded = true
//                    await viewModel.fetchGames(body: "sort order desc;")
                    await viewModel.fetchTrendingGames()
                    if let trendingGames = viewModel.trendingGames {
                        games = trendingGames
                    }
                    var gameIds: [Int] = []
                    print("gameidsdafdasfojdsgj")
                    for game in viewModel.games {
                        gameIds.append(game.id)
//                        print(game.id)
                    }
                    games.shuffle()
                    // Filter trending games list by genre
                    adventureGames = games.filter { game in
                        game.genres?.contains { genre in
                            genre.name == "Adventure"
                        } ?? false
                    }
                    adventureGames.shuffle()
                    rpgGames = games.filter { game in
                        game.genres?.contains { genre in
                            genre.name == "Role-playing (RPG)"
                        } ?? false
                    }
                    rpgGames.shuffle()
                    simGames = games.filter { game in
                        game.genres?.contains { genre in
                            genre.name == "Role-playing (RPG)"
                        } ?? false
                    }
                    indieGames = games.filter { game in
                        game.genres?.contains { genre in
                            genre.name == "Indie"
                        } ?? false
                    }
                    indieGames.shuffle()
                    platformerGames = games.filter { game in
                        game.genres?.contains { genre in
                            genre.name == "Platform"
                        } ?? false
                    }
                    platformerGames.shuffle()
                }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(games) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
            Text("Adventure Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(adventureGames) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
            .padding(.horizontal)
            Text("Role-playing Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(rpgGames) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
            Text("Simulation Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(simGames) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
            Text("Indie Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(indieGames) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
            Text("Platformer Games")
                .font(.title2)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding([.top, .leading])
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    ForEach(platformerGames) { game in
                        VStack {
                            Text(game.name)
                                .font(.caption)
                            if let gameCover = game.cover {
                                if let coverURL = gameCover.imageURL {
                                    AsyncImage(url: coverURL) { image in
                                        image
                                            .image?.resizable()
                                            .scaledToFit()
                                            .frame(width: 200, height: 200)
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
            }
        Spacer()
        }
        .sheet(item: $selectedGame) { game in
            GameCardView(game: game, favoritesStore: favoritesStore)
        }
    }
}

#Preview {
    BrowseView(favoritesStore: FavoritesStore())
}
