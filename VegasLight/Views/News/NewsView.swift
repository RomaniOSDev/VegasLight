//
//  NewsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 29.10.2025.
//

import SwiftUI

struct NewsView: View {
    @StateObject private var viewModel = NewsViewModel()

    var body: some View {
        NavigationStack {
            ZStack{
                MainBackView()
                content
            }
            .navigationTitle("News")
        }
        .task {
            await viewModel.load()
        }
    }
}

#Preview {
    NewsView()
}

private extension NewsView {
    @ViewBuilder
    var content: some View {
        if viewModel.isLoading {
            ProgressView()
        } else if let error = viewModel.errorMessage {
            VStack(spacing: 12) {
                Text("Failed to load news")
                    .font(.headline)
                Text(error)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
                .padding(.top, 8)
            }
            .padding()
        } else {
            List(viewModel.articles) { article in
                NavigationLink(destination: NewsDetailView(article: article)) {
                    NewsRow(article: article)
                }
                .listRowBackground(Color.clear)
                .background(Color.clear)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
    }
}

private struct NewsRow: View {
    let article: NewsArticle

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top, spacing: 12) {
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
                            image.resizable().scaledToFill()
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
                    .frame(width: 96, height: 96)
                    .clipped()
                    .cornerRadius(8)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text(article.title ?? "Untitled")
                        .font(.headline)
                        .foregroundColor(.white)
                        .lineLimit(3)
                    HStack(spacing: 8) {
                        if let source = article.source.name { Text(source) }
                        Text(formattedDate(article.publishedAt))
                            .foregroundColor(.secondary)
                    }
                    .font(.caption)
                }
            }
            if let description = article.description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .lineLimit(3)
            }
            Link("Open article", destination: URL(string: article.url)!)
                .font(.footnote)
        }
        .padding()
        .background {
            Color.bluApp
                .cornerRadius(10)
                .opacity(0.7)
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        return formatter.localizedString(for: date, relativeTo: Date())
    }
}
