//
//  MatchCardView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 23.10.2025.
//

import SwiftUI

struct MatchCardView: View {
    let card: MatchGameCard
    let onTap: () -> Void
    @EnvironmentObject var matchViewModel: MatchViewModel
    
    var body: some View {
        Button(action: onTap) {
                
                if card.isFlipped || card.isMatched {
                    // Show card image
                    Image(card.card.imageName)
                        .resizable()
                        .frame(width: 100, height: 100)
                } else {
                    Image(.nocard)
                        .resizable()
                        .frame(width: 100, height: 100)
                }
            
        }
        .disabled(card.isFlipped || card.isMatched || matchViewModel.isCheckingMatch)
        .scaleEffect(card.isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: card.isFlipped)
        .animation(.easeInOut(duration: 0.2), value: card.isMatched)
        .animation(.easeInOut(duration: 0.2), value: card.isSelected)
    }
}

#Preview {
    MatchCardView(card: MatchGameCard(card: MatchCard.card1), onTap: {})
}
