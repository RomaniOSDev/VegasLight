//
//  NewsArticle.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import Foundation

struct NewsAPIResponse: Codable {
    let status: String
    let totalResults: Int?
    let articles: [NewsArticle]
}

struct NewsArticle: Codable, Identifiable {
    struct Source: Codable {
        let id: String?
        let name: String?
    }

    let source: Source
    let author: String?
    let title: String?
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: Date
    let content: String?

    var id: String { url }
}

extension ISO8601DateFormatter {
    static let newsAPIDateFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }()
}

extension JSONDecoder {
    static let newsAPIDecoder: JSONDecoder = {
        let decoder = JSONDecoder()
        // NewsAPI uses ISO8601; sometimes with fractional seconds
        decoder.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let dateString = try container.decode(String.self)
            if let date = ISO8601DateFormatter.newsAPIDateFormatter.date(from: dateString) {
                return date
            }
            // Fallback without fractional seconds
            let fallback = ISO8601DateFormatter()
            fallback.formatOptions = [.withInternetDateTime]
            if let date = fallback.date(from: dateString) {
                return date
            }
            throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid date: \(dateString)")
        }
        return decoder
    }()
}


