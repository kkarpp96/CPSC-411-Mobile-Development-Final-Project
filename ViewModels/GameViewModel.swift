import Foundation
import Combine

@MainActor
class GameViewModel: ObservableObject {
    @Published var games: [Game] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var popularityPrimitives: [PopularityPrimitive]?
    @Published var trendingGames: [Game]?
    
    private let service = IGDBService.shared

    /// Searches movies matching the search query.
    func searchGames(query: String) async {
        let trimmedQuery = query.trimmingCharacters(in: .whitespaces)
        guard !trimmedQuery.isEmpty else {
            print("TRIMMED QUERY IS EMPTY")
            return
        }

        isLoading = true
        errorMessage = nil

        do {
            let fetchedGames = try await service.fetchGamesQuery(searchQuery: trimmedQuery)
            self.games = fetchedGames
        } catch {
            self.errorMessage = "Failed to search games: \(error.localizedDescription)"
        }
//        print(self.games)

        isLoading = false
    }
    
    func fetchGames(body: String) async {
        isLoading = true
        errorMessage = nil
        do {
            let fetchedGames = try await service.fetchGames(requestBody: body)
            self.games = fetchedGames
        } catch {
            self.errorMessage = "Failed to fetch games: \(error.localizedDescription)"
        }
        print(self.games)

        isLoading = false
    }
    
//    func fetchPopularity(for gameIds: [Int]) async {
//        isLoading = true
//        errorMessage = nil
//    
//        print("viewmodel gameIds RIGHT HERE")
//        print(gameIds)
//        do {
//            let fetchedPrimitives = try await service.fetchPopularity(for: gameIds)
//            self.popularityPrimitives = fetchedPrimitives
//        } catch {
//            print("Failed to fetch games: \(error.localizedDescription)")
//            self.errorMessage = "Failed to fetch games: \(error.localizedDescription)"
//        }
//        if let primitives = popularityPrimitives {
//            if let firstPrimitave = primitives.first {
//                print(firstPrimitave.game_id)
//            } else { print("dang1") }
//        } else { print("dang2")}
//
//        isLoading = false
//    }
    
    func fetchTrendingGames(params: String?=nil) async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedGames = try await service.fetchTrendingGames(params: params)
            self.trendingGames = fetchedGames
        } catch {
            print("Failed to fetch games: \(error.localizedDescription)")
            self.errorMessage = "Failed to fetch games: \(error.localizedDescription)"
        }

        isLoading = false
    }

//    func fetchTrendingGames() async {
//        isLoading = true
//        errorMessage = nil
//
//        do {
//            let fetchedGames = try await service.fetchTrendingGames()
//            self.games = fetchedGames
//        } catch {
//            self.errorMessage = "Failed to fetch games: \(error.localizedDescription)"
//        }
//        print(self.games)
//
//        isLoading = false
//    }
}
