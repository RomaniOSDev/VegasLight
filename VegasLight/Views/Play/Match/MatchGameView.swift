//
//  MatchGameView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct MatchGameView: View {
    @StateObject private var matchViewModel = MatchViewModel()
    
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)
    
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Header with stats
                VStack(spacing: 10) {
                    HStack {
                        VStack(alignment: .leading) {
                            ZStack {
                                Image(.countQuestionLabel)
                                    .resizable()
                                    .frame(width: 120, height: 60)
                                Text("\(matchViewModel.getFormattedTime(matchViewModel.timeElapsed)) sec")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            }
                            
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text("Best Time")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.6))
                            
                            Text(matchViewModel.bestTime > 0 ? matchViewModel.getFormattedTime(matchViewModel.bestTime) : "--:--")
                                .font(.headline)
                                .foregroundColor(.yellow)
                        }
                    }
                    .padding(.horizontal)
                }
                Spacer()
                // Game Grid
                LazyVGrid(columns: columns, spacing: 10) {
                    ForEach(matchViewModel.cards) { card in
                        MatchCardView(card: card) {
                            matchViewModel.selectCard(card)
                        }
                        .environmentObject(matchViewModel)
                    }
                }
                .padding(.horizontal)
                
                
                Spacer()
            }
            .padding(.vertical)
        }
        .onAppear(perform: {
            matchViewModel.startGame()
        })
        .onDisappear(perform: {
            matchViewModel.resetGame()
        })
        .sheet(isPresented: $matchViewModel.gameCompleted) {
            MatchResultsView()
                .environmentObject(matchViewModel)
        }
    }
}



struct MatchButtonStyle: ButtonStyle {
    let color: Color
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(color)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white, lineWidth: 1)
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    NavigationStack {
        MatchGameView()
    }
}

