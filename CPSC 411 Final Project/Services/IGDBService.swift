import Foundation

class IGDBService {
    static let shared = IGDBService()
    
    // TODO: REMOVE REMOVE REMOVE
//    private let clientID = "rg2fo78ufrx02cqo9x9flnsii2ydm0"
//    private let accessToken = "484kq4w0ydc1rgsx6y9rnhtffmx1qq"
    
    private var clientID: String {
        Bundle.main.object(forInfoDictionaryKey: "IGDB_CLIENT_ID") as? String ?? ""
    }
    private var accessToken: String {
        Bundle.main.object(forInfoDictionaryKey: "IGDB_ACCESS_TOKEN") as? String ?? ""
    }
    
    private let bodyBase = "fields name, rating, summary, cover.image_id, genres.name, platforms.name, screenshots.image_id;"
    
    func fetchGamesQuery(searchQuery: String = "") async throws -> [Game] {
        print("ACCESS TOKEN", accessToken)
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
//            print("INVALID URL")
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
//        if let httpResponse = response as? HTTPURLResponse {
//            print(httpResponse)
//            print("request:")
//            print(request.self)
//        }
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
//            print("BAD SERVER RESPONSE")
            throw URLError(.badServerResponse)
        }
        do {
//            if let rawJSON = String(data: data, encoding: .utf8) {
//                print(rawJSON)
//            } else {
//                print("failed to print raw JSON")
//            }
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
//            print(igdbResponse)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }
    
    func fetchGames(requestBody: String = "") async throws -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
//            print("INVALID URL")
            throw URLError(.badURL)
        }
        
        print("James Baxter")
        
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
        
        print(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
//        if let httpResponse = response as? HTTPURLResponse {
//            print(httpResponse)
//            print("request:")
//            print(request.self)
//        }
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
//            print("BAD SERVER RESPONSE")
            throw URLError(.badServerResponse)
        }
        do {
//            if let rawJSON = String(data: data, encoding: .utf8) {
//                print(rawJSON)
//            } else {
//                print("failed to print raw JSON")
//            }
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
//            print(igdbResponse)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }
    
//    func fetchPopularity(for gameIds: [Int]) async throws -> [PopularityPrimitive] {
//        guard let url = URL(string: "https://api.igdb.com/v4/popularity_primatives") else {
//            throw URLError(.badURL)
//        }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
//        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
//        request.setValue("text/plain", forHTTPHeaderField: "Accept")
//        
//        print(gameIds)
//        let idsString = gameIds.map(String.init).joined(separator: ",")
//        print("idsString: !!!!!")
//        print(idsString)
//        let query = "fields game_id, value, popularity_type, external_popularity_source; where game_id = (\(idsString)); sort value desc; limit 50;"
//        print("QUERY" + query)
//        
//        request.httpBody = query.data(using: .utf8)
//        
//        let (data, response) = try await URLSession.shared.data(for: request)
//        
//        print("ACTUALLY HEREEEJ")
//        if let httpResponse = response as? HTTPURLResponse {
//            print(httpResponse)
//            print("request:")
//            print(request.self)
//        }
//        
//        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
//            throw URLError(.badServerResponse)
//        }
//        
//        return try JSONDecoder().decode([PopularityPrimitive].self, from: data)
//    }
    
//    func fetchTrendingGames() async throws -> [Game] {
//        guard let url = URL(string: "https://api.igdb.com/v4/popularity_primatives") else {
////            print("INVALID URL")
//            throw URLError(.badURL)
//        }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("https://api.igdb.com/v4/popularity_primatives", forHTTPHeaderField: "POST")
//        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
//        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
//        request.setValue("text/plain", forHTTPHeaderField: "content-Type")
//        
//        // Format search text
//        let body = "fields game_id, value, popularity_type; where popularity_type = 1; sort value desc; limit 20;"
//        request.httpBody = body.data(using: .utf8)
//        
//        let (data, response) = try await URLSession.shared.data(for: request)
//        if let httpResponse = response as? HTTPURLResponse {
//            print(httpResponse)
//            print("request:")
//            print(request.self)
//        }
//        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
////            print("BAD SERVER RESPONSE")
//            throw URLError(.badServerResponse)
//        }
//        do {
////            if let rawJSON = String(data: data, encoding: .utf8) {
////                print(rawJSON)
////            } else {
////                print("failed to print raw JSON")
////            }
//            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
////            print(igdbResponse)
//            return igdbResponse
//        } catch {
//            print("Error: \(error)")
//        }
//        return []
//    }
    
//    // THIS IS THE GOOD ONE
//    func fetchPopularity(for gameIds: [Int]) async throws -> [PopularityPrimitive] {
//        guard let url = URL(string: "https://api.igdb.com/v4/popularity_primitives") else {
//    //            print("INVALID URL")
//            throw URLError(.badURL)
//        }
//        
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("https://api.igdb.com/v4/popularity_primitives", forHTTPHeaderField: "POST")
//        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
//        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
////        request.setValue("text/plain", forHTTPHeaderField: "content-Type")
//        
//        // Format search text
//        let idsString = gameIds.map(String.init).joined(separator: ",")
//        print("IDSSTRING BRO: " + idsString)
//        let body = "fields game_id, value, popularity_type, external_popularity_source; where game_id = (\(idsString)) & popularity_type = 1; sort value desc; limit 50;"
//        request.httpBody = body.data(using: .utf8)
//        
//        let (data, response) = try await URLSession.shared.data(for: request)
//            if let httpResponse = response as? HTTPURLResponse {
//                print(httpResponse)
//                print("request:")
//                print(request.self)
//            }
//
//        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
//    //            print("BAD SERVER RESPONSE")
//            throw URLError(.badServerResponse)
//        }
//        do {
//    //            if let rawJSON = String(data: data, encoding: .utf8) {
//    //                print(rawJSON)
//    //            } else {
//    //                print("failed to print raw JSON")
//    //            }
//            let igdbResponse = try JSONDecoder().decode([PopularityPrimitive].self, from: data)
//    //            print(igdbResponse)
//            return igdbResponse
//        } catch {
//            print("Error: \(error)")
//        }
//        return []
//    }

    func fetchTrendingGames(params: String?=nil) async throws -> [Game] {
        guard let url = URL(string: "https://api.igdb.com/v4/games") else {
    //            print("INVALID URL")
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("https://api.igdb.com/v4/games", forHTTPHeaderField: "POST")
        request.setValue(clientID, forHTTPHeaderField: "Client-ID")
        request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
//        request.setValue("text/plain", forHTTPHeaderField: "content-Type")
        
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
        print("IDSSTRING BRO: " + idsString)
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
    //            print("BAD SERVER RESPONSE")
            throw URLError(.badServerResponse)
        }
        do {
    //            if let rawJSON = String(data: data, encoding: .utf8) {
    //                print(rawJSON)
    //            } else {
    //                print("failed to print raw JSON")
    //            }
            let igdbResponse = try JSONDecoder().decode([Game].self, from: data)
    //            print(igdbResponse)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }

    private func fetchPopularPrimitives(params: String?=nil) async throws -> [PopularityPrimitive] {
        guard let url = URL(string: "https://api.igdb.com/v4/popularity_primitives") else {
    //            print("INVALID URL")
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
//            if let httpResponse = response as? HTTPURLResponse {
//                print(httpResponse)
//                print("request:")
//                print(request.self)
//            }

        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
    //            print("BAD SERVER RESPONSE")
            throw URLError(.badServerResponse)
        }
        do {
    //            if let rawJSON = String(data: data, encoding: .utf8) {
    //                print(rawJSON)
    //            } else {
    //                print("failed to print raw JSON")
    //            }
            let igdbResponse = try JSONDecoder().decode([PopularityPrimitive].self, from: data)
            print(igdbResponse)
            return igdbResponse
        } catch {
            print("Error: \(error)")
        }
        return []
    }
    
}
