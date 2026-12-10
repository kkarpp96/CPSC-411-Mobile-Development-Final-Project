import Foundation

class IGDBService {
    static let shared = IGDBService()
    
    // Take client id and access token from xcconfig
    private var clientID: String {
        Bundle.main.object(forInfoDictionaryKey: "IGDB_CLIENT_ID") as? String ?? ""
    }
    private var accessToken: String {
        Bundle.main.object(forInfoDictionaryKey: "IGDB_ACCESS_TOKEN") as? String ?? ""
    }
    
    private let bodyBase = "fields name, rating, summary, cover.image_id, genres.name, platforms.name, screenshots.image_id;"
    
    // Search for games by name
    func fetchGamesQuery(searchQuery: String = "") async throws -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("https://api.igdb.com/v4/games", forHTTPHeaderField: "POST")
        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.setValue("text/plain", forHTTPHeaderField: "content-Type")
        
        // Format search text
        var body = bodyBase
        if !searchQuery.isEmpty {
            body += " search \"\(searchQuery)\";"
        } else {
            body += " sort rating desc;"
        }
        request.httpBody = body.data(using: .utf8)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        do {
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }
    
    func fetchGames(requestBody: String = "") async throws -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("https://api.igdb.com/v4/games", forHTTPHeaderField: "POST")
        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        request.setValue("text/plain", forHTTPHeaderField: "content-Type")
        
        // Format search text
        var body = bodyBase
        body += " " + requestBody
        request.httpBody = body.data(using: .utf8)
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        do {
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }

    func fetchTrendingGames(params: String?=nil) async throws -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("https://api.igdb.com/v4/games", forHTTPHeaderField: "POST")
        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        
        // Request top games with just ids and popularity scores
        let popularityPrimitives = try await fetchPopularPrimitives()
        
        // Convert response to list of ids
        var gameIds: [Int] = []
        for primitive in popularityPrimitives {
            gameIds.append(primitive.game_id)
        }
        
        // Format search text
        var body = bodyBase
        let idsString = gameIds.map(String.init).joined(separator: ",")
        body += " where id = (\(idsString))"
        if let extraParams = params {
            body += " & " + extraParams
        } else { body += ";"}
        body += " limit 100;"
        request.httpBody = body.data(using: .utf8)
        
        let (data, response) = try await URLSession.shared.data(for: request)
            if let httpResponse = response as? HTTPURLResponse {
                print(httpResponse)
                print("request:")
                print(request.self)
            }

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        do {
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }

    // Get most popular popularity scores + game ids
    private func fetchPopularPrimitives(params: String?=nil) async throws -> [PopularityPrimitive] {
        guard let url = URL(string: "https://api.igdb.com/v4/popularity_primitives") else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("https://api.igdb.com/v4/popularity_primitives", forHTTPHeaderField: "POST")
        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")

        let body = "fields game_id, value, popularity_type; where popularity_type = 3; sort value desc; limit 100;"
        request.httpBody = body.data(using: .utf8)

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        do {
            let igdbResponse = try JSONDecoder().decode([PopularityPrimitive].self, from: data)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }
}
