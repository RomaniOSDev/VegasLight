//
//  QuizResultsView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct QuizResultsView: View {
    @EnvironmentObject var quizViewModel: QuizViewModel
    @Environment(\.dismiss) private var dismiss
    
    private var result: QuizResult {
        quizViewModel.getFinalResult()
    }
    
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 10) {
                    Text("Quiz Complete!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .shadow(color: .black, radius: 2)
                    
                    Text("\(result.score)/\(result.totalQuestions)")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundColor(.white)
                }
                
                Image(.cupofWin)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                // Performance Message
                VStack(spacing: 10) {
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
                    quizViewModel.resetGame()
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
        switch result.percentage {
        case 90...100:
            return "🏆 Outstanding! You're a Vegas expert!"
        case 80..<90:
            return "🌟 Excellent work! You know Vegas very well!"
        case 70..<80:
            return "👍 Good job! You have solid Vegas knowledge!"
        case 60..<70:
            return "✅ Not bad! You passed the quiz!"
        default:
            return "💪 Keep learning about Vegas! Practice makes perfect!"
        }
    }
    
    private func formatTime(_ timeInterval: TimeInterval) -> String {
        let minutes = Int(timeInterval) / 60
        let seconds = Int(timeInterval) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct QuizButtonStyle: ButtonStyle {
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
        QuizResultsView()
            .environmentObject({
                let vm = QuizViewModel()
                vm.startQuiz(difficulty: .easy)
                vm.score = 7
                vm.gameCompleted = true
                return vm
            }())
    }
}


