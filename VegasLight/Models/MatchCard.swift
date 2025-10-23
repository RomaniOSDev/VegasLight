//
//  MatchCard.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import Foundation

enum MatchCard: String, CaseIterable {
    case card1 = "card1"
    case card2 = "card2"
    case card3 = "card3"
    case card4 = "card4"
    case card5 = "card5"
    case card6 = "card6"
    
    var imageName: String {
        return self.rawValue
    }
}

struct MatchGameCard: Identifiable, Equatable {
    let id = UUID()
    let card: MatchCard
    var isFlipped: Bool = false
    var isMatched: Bool = false
    var isSelected: Bool = false
    
    static func == (lhs: MatchGameCard, rhs: MatchGameCard) -> Bool {
        return lhs.id == rhs.id
    }
}

