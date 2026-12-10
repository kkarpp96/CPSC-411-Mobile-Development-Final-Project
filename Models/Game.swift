//
//  Game.swift
//  CPSC 411 Final Project
//
//  Created by Kay Karpp on 12/8/26.
//

import Foundation

struct Game: Identifiable, Codable {
    let id: Int
    let name: String
    let summary: String?
    let cover: Cover?
    let genres: [Genre]?
    let platforms: [Platform]?
    let screenshots: [Screenshot]?
}

struct PopularityPrimitive: Codable {
    let game_id: Int
    let value: Double
    let popularity_type: Int
    let external_popularity_source: Int?
}

struct Cover: Codable {
    let id: Int
    let image_id: String?
    var imageURL: URL? {
        guard let im_id = image_id else {
            return nil
        }
        return URL(string: "https://images.igdb.com/igdb/image/upload/t_cover_big/\(im_id).jpg")
    }
}

struct Genre: Codable {
    let id: Int
    let name: String
}

struct Platform: Codable {
    let id: Int
    let name: String
}

struct Screenshot: Codable, Hashable {
    let id: Int
    let image_id: String?
    var imageURL: URL? {
        guard let im_id = image_id else {
            return nil
        }
        return URL(string: "https://images.igdb.com/igdb/image/upload/t_screenshot_med/\(im_id).jpg")
    }
}
