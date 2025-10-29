//
//  NewsAPIClient.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import Foundation

final class NewsAPIClient {
    static let shared = NewsAPIClient()

    // NOTE: For production, consider storing this securely.
    private let apiKey = "3f44742c4abc42d9a6401da6a4335aa8"
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchLasVegasNews(page: Int = 1, pageSize: Int = 30) async throws -> [NewsArticle] {
        var components = URLComponents(string: "https://newsapi.org/v2/everything")!
        components.queryItems = [
            URLQueryItem(name: "qInTitle", value: "\"Las Vegas\""),
            URLQueryItem(name: "language", value: "en"),
            URLQueryItem(name: "sortBy", value: "publishedAt"),
            URLQueryItem(name: "pageSize", value: String(pageSize)),
            URLQueryItem(name: "page", value: String(page))
        ]

        var request = URLRequest(url: components.url!)
        request.addValue(apiKey, forHTTPHeaderField: "X-Api-Key")

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }
        let decoded = try JSONDecoder.newsAPIDecoder.decode(NewsAPIResponse.self, from: data)
        return decoded.articles
    }
}


