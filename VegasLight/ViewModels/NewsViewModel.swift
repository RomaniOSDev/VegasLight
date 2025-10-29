//
//  NewsViewModel.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import Foundation
import Combine

@MainActor
final class NewsViewModel: ObservableObject {
    @Published var articles: [NewsArticle] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            let items = try await NewsAPIClient.shared.fetchLasVegasNews()
            articles = items
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}


