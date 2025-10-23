//
//  QuizViewModel.swift
//  VegasLight
//
//  Created by Роман Главацкий on 21.10.2025.
//

import Combine
import Foundation

final class QuizViewModel: ObservableObject {
    @Published var currentQuestion: QuizQuestion?
    @Published var currentQuestionIndex: Int = 0
    @Published var score: Int = 0
    @Published var selectedAnswer: Int? = nil
    @Published var showResult: Bool = false
    @Published var isCorrect: Bool = false
    @Published var gameCompleted: Bool = false
    @Published var timeRemaining: Int = 30
    @Published var difficulty: QuizDifficulty = .easy
    
    private var questions: [QuizQuestion] = []
    private var timer: Timer?
    private var startTime: Date?
    
    init() {
        loadQuestions()
    }
    
    func startQuiz(difficulty: QuizDifficulty) {
        self.difficulty = difficulty
        self.questions = getQuestionsForDifficulty(difficulty)
        self.currentQuestionIndex = 0
        self.score = 0
        self.gameCompleted = false
        self.showResult = false
        self.selectedAnswer = nil
        self.startTime = Date()
        
        if !questions.isEmpty {
            currentQuestion = questions[0]
            startTimer()
        }
    }
    
    func selectAnswer(_ answerIndex: Int) {
        guard selectedAnswer == nil else { return }
        
        selectedAnswer = answerIndex
        isCorrect = answerIndex == currentQuestion?.correctAnswer
        
        if isCorrect {
            score += 1
        }
        
        stopTimer()
        showResult = true
        
        // Auto-advance after 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.nextQuestion()
        }
    }
    
    func nextQuestion() {
        showResult = false
        selectedAnswer = nil
        
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            currentQuestion = questions[currentQuestionIndex]
            timeRemaining = 30
            startTimer()
        } else {
            completeGame()
        }
    }
    
    func resetGame() {
        currentQuestion = nil
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        showResult = false
        isCorrect = false
        gameCompleted = false
        timeRemaining = 30
        stopTimer()
    }
    
    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.timeUp()
            }
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func timeUp() {
        stopTimer()
        selectedAnswer = -1 // Indicate time up
        showResult = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            self.nextQuestion()
        }
    }
    
    private func completeGame() {
        stopTimer()
        gameCompleted = true
    }
    
    func getFinalResult() -> QuizResult {
        let timeSpent = Date().timeIntervalSince(startTime ?? Date())
        return QuizResult(
            score: score,
            totalQuestions: questions.count,
            difficulty: difficulty,
            timeSpent: timeSpent
        )
    }
    
    private func loadQuestions() {
        // Questions will be loaded when starting a quiz
    }
    
    private func getQuestionsForDifficulty(_ difficulty: QuizDifficulty) -> [QuizQuestion] {
        switch difficulty {
        case .easy:
            return getEasyQuestions()
        case .medium:
            return getMediumQuestions()
        case .hard:
            return getHardQuestions()
        }
    }
    
    private func getEasyQuestions() -> [QuizQuestion] {
        return [
            QuizQuestion(
                id: 1,
                question: "Where is Las Vegas located?",
                options: ["Texas", "Nevada", "California"],
                correctAnswer: 1,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 2,
                question: "What does *Las Vegas* mean in Spanish?",
                options: ["The Meadows", "City of Light", "The Sands"],
                correctAnswer: 0,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 3,
                question: "What is the main street in Las Vegas?",
                options: ["Fremont", "The Strip", "Main"],
                correctAnswer: 1,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 4,
                question: "Where are the dancing fountains?",
                options: ["Bellagio", "Wynn", "Luxor"],
                correctAnswer: 0,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 5,
                question: "What symbol is on the \"Welcome to Vegas\" sign?",
                options: ["Star", "Heart", "Coin"],
                correctAnswer: 0,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 6,
                question: "Who is called \"The King\" of Vegas?",
                options: ["Elvis Presley", "Frank Sinatra", "Tom Jones"],
                correctAnswer: 0,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 7,
                question: "Which hotel is shaped like a pyramid?",
                options: ["Mirage", "Excalibur", "Luxor"],
                correctAnswer: 2,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 8,
                question: "Where is the neon canopy?",
                options: ["Fremont Street", "Sahara Ave", "Tropicana Blvd"],
                correctAnswer: 0,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 9,
                question: "What's the giant observation wheel called?",
                options: ["Sky Eye", "High Roller", "Vegas View"],
                correctAnswer: 1,
                difficulty: .easy
            ),
            QuizQuestion(
                id: 10,
                question: "Famous magician performing in Vegas?",
                options: ["David Copperfield", "David Blaine", "Criss Angel"],
                correctAnswer: 0,
                difficulty: .easy
            )
        ]
    }
    
    private func getMediumQuestions() -> [QuizQuestion] {
        return [
            QuizQuestion(
                id: 11,
                question: "When was Las Vegas founded?",
                options: ["1829", "1905", "1950"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 12,
                question: "Who designed the \"Welcome to Vegas\" sign?",
                options: ["Thomas Hart", "Betty Willis", "John Nash"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 13,
                question: "Hotel with an Eiffel Tower replica?",
                options: ["Bellagio", "Paris", "Mirage"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 14,
                question: "Which hotel looks like a castle?",
                options: ["Excalibur", "Tropicana", "Wynn"],
                correctAnswer: 0,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 15,
                question: "Hotel with canals and gondolas?",
                options: ["Bellagio", "The Venetian", "Flamingo"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 16,
                question: "Magicians with white tigers?",
                options: ["Siegfried & Roy", "Penn & Teller", "Criss & Blaine"],
                correctAnswer: 0,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 17,
                question: "Where is the Cirque du Soleil show \"O\"?",
                options: ["Bellagio", "MGM", "Mirage"],
                correctAnswer: 0,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 18,
                question: "Which lake supplies water to Vegas?",
                options: ["Tahoe", "Mead", "Powell"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 19,
                question: "Which hotel has a visible light beam from space?",
                options: ["Wynn", "Luxor", "Paris"],
                correctAnswer: 1,
                difficulty: .medium
            ),
            QuizQuestion(
                id: 20,
                question: "What is Fremont Street?",
                options: ["Casino", "Street", "Restaurant"],
                correctAnswer: 1,
                difficulty: .medium
            )
        ]
    }
    
    private func getHardQuestions() -> [QuizQuestion] {
        return [
            QuizQuestion(
                id: 21,
                question: "First hotel on The Strip?",
                options: ["El Rancho Vegas", "Flamingo", "Golden Nugget"],
                correctAnswer: 0,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 22,
                question: "Who opened the Flamingo?",
                options: ["Frank Costello", "Bugsy Siegel", "Meyer Lansky"],
                correctAnswer: 1,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 23,
                question: "Largest hotel by rooms?",
                options: ["Wynn", "Bellagio", "MGM Grand"],
                correctAnswer: 2,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 24,
                question: "When were gambling laws legalized in Nevada?",
                options: ["1920", "1931", "1955"],
                correctAnswer: 1,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 25,
                question: "Major EDM festival in Vegas?",
                options: ["Ultra", "EDC", "Coachella"],
                correctAnswer: 1,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 26,
                question: "Comedian from \"Carrot Top\" show?",
                options: ["Scott Thompson", "Jim Carrey", "Kevin Hart"],
                correctAnswer: 0,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 27,
                question: "Comedy magician duo?",
                options: ["Penn & Teller", "Copperfield & Angel", "Siegfried & Roy"],
                correctAnswer: 0,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 28,
                question: "Big arena for shows and fights?",
                options: ["Vegas Dome", "T-Mobile Arena", "MGM Bowl"],
                correctAnswer: 1,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 29,
                question: "Where is Cirque du Soleil's \"O\" performed?",
                options: ["Bellagio", "Wynn", "Mirage"],
                correctAnswer: 0,
                difficulty: .hard
            ),
            QuizQuestion(
                id: 30,
                question: "Famous vintage neon sign in Neon Museum?",
                options: ["Golden Sun", "Stardust", "Flamingo Light"],
                correctAnswer: 1,
                difficulty: .hard
            )
        ]
    }
}
