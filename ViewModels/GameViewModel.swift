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
    
    func searchGames(query: String) async {
        let trimmedQuery = query.trimmingCharacters(in: .whitespaces)
        guard !trimmedQuery.isEmpty else {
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
        
        isLoading = false
    }
    
    func fetchTrendingGames(params: String?=nil) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedGames = try await service.fetchTrendingGames(params: params)
            self.trendingGames = fetchedGames
        } catch {
            self.errorMessage = "Failed to fetch games: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
}
