//
//  QuizQuestion.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import Foundation

enum QuizDifficulty: String, CaseIterable {
    case easy = "EASY"
    case medium = "MEDIUM"
    case hard = "HARD"
    
    var emoji: String {
        switch self {
        case .easy: return "🟢"
        case .medium: return "🟠"
        case .hard: return "🔴"
        }
    }
    
    var color: String {
        switch self {
        case .easy: return "green"
        case .medium: return "orange"
        case .hard: return "red"
        }
    }
}

struct QuizQuestion {
    let id: Int
    let question: String
    let options: [String]
    let correctAnswer: Int // Index of correct answer (0-3)
    let difficulty: QuizDifficulty
    
    init(id: Int, question: String, options: [String], correctAnswer: Int, difficulty: QuizDifficulty) {
        self.id = id
        self.question = question
        self.options = options
        self.correctAnswer = correctAnswer
        self.difficulty = difficulty
    }
}

struct QuizResult {
    let score: Int
    let totalQuestions: Int
    let difficulty: QuizDifficulty
    let timeSpent: TimeInterval
    
    var percentage: Double {
        return Double(score) / Double(totalQuestions) * 100
    }
    
    var isPassed: Bool {
        return percentage >= 60.0 // 60% to pass
    }
}


