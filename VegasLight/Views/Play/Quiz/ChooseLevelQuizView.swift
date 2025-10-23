//
//  ChooseLevelQuizView.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import SwiftUI

struct ChooseLevelQuizView: View {
    @StateObject private var quizViewModel = QuizViewModel()
    
    var body: some View {
        ZStack {
            Image(.playBack)
                .resizable()
                .ignoresSafeArea()
            
            
                
                VStack(spacing: 20) {
                    // Easy Level
                    NavigationLink {
                        QuizGameView()
                            .environmentObject(quizViewModel)
                            .onAppear {
                                quizViewModel.startQuiz(difficulty: .easy)
                            }
                    } label: {
                        Image(.easuLabel)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                    // Medium Level
                    NavigationLink {
                        QuizGameView()
                            .environmentObject(quizViewModel)
                            .onAppear {
                                quizViewModel.startQuiz(difficulty: .medium)
                            }
                    } label: {
                        Image(.mediumLabel)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    
                    // Hard Level
                    NavigationLink {
                        QuizGameView()
                            .environmentObject(quizViewModel)
                            .onAppear {
                                quizViewModel.startQuiz(difficulty: .hard)
                            }
                    } label: {
                        Image(.hardLabel)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                
                
               
            }
            .padding()
        }
    }
}



#Preview {
    NavigationStack {
        ChooseLevelQuizView()
    }
}
