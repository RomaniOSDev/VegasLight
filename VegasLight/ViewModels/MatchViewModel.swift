//
//  MatchViewModel.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import Combine
import Foundation

final class MatchViewModel: ObservableObject {
    @Published var cards: [MatchGameCard] = []
    @Published var gameCompleted: Bool = false
    @Published var timeElapsed: Int = 0
    @Published var moves: Int = 0
    @Published var bestTime: Int = 0
    @Published var isGameStarted: Bool = false
    @Published var isCheckingMatch: Bool = false
    
    private var timer: Timer?
    private var selectedCards: [MatchGameCard] = []
    private let userDefaults = UserDefaults.standard
    private let bestTimeKey = "MatchGameBestTime"
    
    init() {
        loadBestTime()
        setupGame()
    }
    
    func startGame() {
        setupGame()
        isGameStarted = true
        startTimer()
    }
    
    func resetGame() {
        setupGame()
        timeElapsed = 0
        moves = 0
        gameCompleted = false
        isGameStarted = false
        isCheckingMatch = false
        stopTimer()
    }
    
    func selectCard(_ card: MatchGameCard) {
        guard !card.isFlipped && !card.isMatched && selectedCards.count < 2 && !isCheckingMatch else { return }
        
        // Find the card in the array and update it
        if let index = cards.firstIndex(where: { $0.id == card.id }) {
            cards[index].isFlipped = true
            cards[index].isSelected = true
            selectedCards.append(cards[index])
            
            if selectedCards.count == 2 {
                moves += 1
                isCheckingMatch = true
                checkForMatch()
            }
        }
    }
    
    private func checkForMatch() {
        guard selectedCards.count == 2 else { return }
        
        let card1 = selectedCards[0]
        let card2 = selectedCards[1]
        
        if card1.card == card2.card {
            // Match found
            if let index1 = cards.firstIndex(where: { $0.id == card1.id }),
               let index2 = cards.firstIndex(where: { $0.id == card2.id }) {
                cards[index1].isMatched = true
                cards[index2].isMatched = true
                cards[index1].isSelected = false
                cards[index2].isSelected = false
            }
            
            // Reset checking flag immediately for matches
            isCheckingMatch = false
            
            // Check if game is completed
            if cards.allSatisfy({ $0.isMatched }) {
                completeGame()
            }
        } else {
            // No match - flip cards back after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.flipCardsBack()
                self.isCheckingMatch = false
            }
        }
        
        selectedCards.removeAll()
    }
    
    private func flipCardsBack() {
        for i in 0..<cards.count {
            if !cards[i].isMatched {
                cards[i].isFlipped = false
                cards[i].isSelected = false
            }
        }
    }
    
    private func setupGame() {
        // Create pairs of cards (6 different cards, 2 of each = 12 total)
        var gameCards: [MatchGameCard] = []
        
        // Add 2 of each card type
        for card in MatchCard.allCases {
            gameCards.append(MatchGameCard(card: card))
            gameCards.append(MatchGameCard(card: card))
        }
        
        // Shuffle the cards
        cards = gameCards.shuffled()
        selectedCards.removeAll()
    }
    
    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.timeElapsed += 1
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func completeGame() {
        stopTimer()
        gameCompleted = true
        
        // Check if this is a new best time
        if bestTime == 0 || timeElapsed < bestTime {
            bestTime = timeElapsed
            saveBestTime()
        }
    }
    
    private func loadBestTime() {
        bestTime = userDefaults.integer(forKey: bestTimeKey)
    }
    
    private func saveBestTime() {
        userDefaults.set(bestTime, forKey: bestTimeKey)
    }
    
    func getFormattedTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%d:%02d", minutes, remainingSeconds)
    }
    
    deinit {
        stopTimer()
    }
}