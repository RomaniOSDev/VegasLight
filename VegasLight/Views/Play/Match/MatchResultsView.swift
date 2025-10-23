//
//  MatchResultsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct MatchResultsView: View {
    @EnvironmentObject var matchViewModel: MatchViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 10) {
                    Text("Match Complete!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(color: .black, radius: 2)
                    
                    Text("\(matchViewModel.getFormattedTime(matchViewModel.timeElapsed))")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Image(.cupofWin)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                // Performance Stats
                VStack(spacing: 15) {
                    HStack {
                        VStack {
                            Text("Time")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text(matchViewModel.getFormattedTime(matchViewModel.timeElapsed))
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.yellow)
                        }
                        
                        Spacer()
                        
                        VStack {
                            Text("Moves")
                                .font(.headline)
                                .foregroundColor(.white)
                            Text("\(matchViewModel.moves)")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.yellow)
                        }
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.black.opacity(0.3))
                    )
                    
                    // Performance Message
                    Text(performanceMessage)
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.black.opacity(0.3))
                        )
                }
                
                Spacer()
                
                Button {
                    matchViewModel.resetGame()
                    matchViewModel.startGame()
                    dismiss()
                } label: {
                    Image(.nextButLabel)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private var performanceMessage: String {
        let timeInSeconds = matchViewModel.timeElapsed
        let moves = matchViewModel.moves
        
        // Performance based on time and moves
        if timeInSeconds <= 30 && moves <= 12 {
            return "🏆 Outstanding! Perfect memory skills!"
        } else if timeInSeconds <= 45 && moves <= 15 {
            return "🌟 Excellent work! Great memory game!"
        } else if timeInSeconds <= 60 && moves <= 18 {
            return "👍 Good job! Solid memory performance!"
        } else if timeInSeconds <= 90 && moves <= 24 {
            return "✅ Not bad! You completed the match!"
        } else {
            return "💪 Keep practicing! Memory improves with time!"
        }
    }
}

#Preview {
    NavigationStack {
        MatchResultsView()
            .environmentObject({
                let vm = MatchViewModel()
                vm.timeElapsed = 45
                vm.moves = 12
                vm.gameCompleted = true
                return vm
            }())
    }
}
