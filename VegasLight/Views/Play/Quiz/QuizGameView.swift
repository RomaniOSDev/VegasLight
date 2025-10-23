//
//  QuizGameView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct QuizGameView: View {
    @EnvironmentObject var quizViewModel: QuizViewModel
    
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            
            if quizViewModel.gameCompleted {
                QuizResultsView()
                    .environmentObject(quizViewModel)
            } else if let question = quizViewModel.currentQuestion {
                VStack(spacing: 20) {
                    // Header with progress and timer
                    VStack(spacing: 10) {
                       
                            CountQuestionView(number: quizViewModel.currentQuestionIndex + 1, height: 50)
                        
                        
                        // Progress bar
                        ProgressView(value: Double(quizViewModel.currentQuestionIndex), total: Double(10))
                            .progressViewStyle(LinearProgressViewStyle(tint: .yellow))
                            .scaleEffect(y: 2)
                        
                        // Timer
                        HStack {
                            Image(systemName: "clock")
                                .foregroundColor(.white)
                            Text("\(quizViewModel.timeRemaining)s")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(quizViewModel.timeRemaining <= 10 ? .red : .white)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Question
                    VStack(spacing: 50) {
                        QuestionTextView(text: question.question)

                        
                        // Answer options
                        VStack(spacing: 15) {
                            ForEach(0..<question.options.count, id: \.self) { index in
                                AnswerButton(
                                    text: question.options[index],
                                    isSelected: quizViewModel.selectedAnswer == index,
                                    isCorrect: quizViewModel.showResult && index == question.correctAnswer,
                                    isWrong: quizViewModel.showResult && quizViewModel.selectedAnswer == index && index != question.correctAnswer,
                                    isTimeUp: quizViewModel.selectedAnswer == -1,
                                    action: {
                                        quizViewModel.selectAnswer(index)
                                    }
                                )
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
    }
}

struct AnswerButton: View {
    let text: String
    let isSelected: Bool
    let isCorrect: Bool
    let isWrong: Bool
    let isTimeUp: Bool
    let action: () -> Void
    
    private var buttonColor: Color {
        if isTimeUp && isCorrect {
            return .green
        } else if isCorrect {
            return .green
        } else if isWrong {
            return .red
        } else if isSelected {
            return .blue
        } else {
            return .white.opacity(0.2)
        }
    }
    
    private var textColor: Color {
        if isCorrect || isWrong || isTimeUp {
            return .white
        } else {
            return .white
        }
    }
    
    var body: some View {
        Button(action: action) {
            HStack {
                Text(text)
                    .font(.body)
                    .fontWeight(.medium)
                    .foregroundColor(textColor)
                    .multilineTextAlignment(.leading)
                
                Spacer()
                
                if isCorrect {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.white)
                } else if isWrong {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.white)
                }
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(buttonColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white, lineWidth: isSelected ? 2 : 1)
                    )
            )
        }
        .disabled(isSelected || isTimeUp)
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#Preview {
    NavigationStack {
        QuizGameView()
            .environmentObject(QuizViewModel())
    }
}


