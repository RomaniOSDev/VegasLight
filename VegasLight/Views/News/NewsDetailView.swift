//
//  NewsDetailView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import SwiftUI

struct NewsDetailView: View {
    let article: NewsArticle

    var body: some View {
        ZStack {
            MainBackView()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if let urlString = article.urlToImage, let url = URL(string: urlString) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                ZStack {
                                    Color.gray.opacity(0.2)
                                    Image(systemName: "photo.artframe.circle")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding()
                                        .foregroundStyle(.pinkApp)
                                }
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                            case .failure:
                                ZStack {
                                    Color.gray.opacity(0.2)
                                    Image(systemName: "photo.artframe.circle")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding()
                                        .foregroundStyle(.pinkApp)
                                }
                            @unknown default:
                                ZStack {
                                    Color.gray.opacity(0.2)
                                    Image(systemName: "photo.artframe.circle")
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .padding()
                                        .foregroundStyle(.pinkApp)
                                }
                            }
                        }
                        .frame(height: 220)
                        .clipped()
                        .cornerRadius(12)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text(article.title ?? "Untitled")
                            .font(.title2.bold())
                            .foregroundColor(.white)

                        HStack(spacing: 8) {
                            if let source = article.source.name, !source.isEmpty {
                                Text(source)
                            }
                            Text(formattedDate(article.publishedAt))
                                .foregroundColor(.secondary)
                        }
                        .font(.caption)
                        .foregroundColor(.white)
                    }

                    if let description = article.description, !description.isEmpty {
                        Text(description)
                            .font(.body)
                            .foregroundColor(.white)
                    }

                    if let content = article.content, !content.isEmpty {
                        Text(content)
                            .font(.body)
                            .foregroundColor(.white)
                    }

                    Link("Open full article", destination: URL(string: article.url)!)
                        .font(.headline)
                        .tint(.pink)
                        .padding(.top, 8)
                }
                .padding()
                .background(
                    Color.bluApp
                        .cornerRadius(12)
                        .opacity(0.7)
                )
                .padding()
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}

#Preview {
    NewsDetailView(article: NewsArticle(
        source: .init(id: nil, name: "Example"),
        author: "Author",
        title: "Sample title",
        description: "Short description",
        url: "https://example.com",
        urlToImage: nil,
        publishedAt: Date(),
        content: "Longer content..."
    ))
}


