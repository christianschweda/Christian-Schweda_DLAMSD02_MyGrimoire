import Foundation

/// Steuert den Ablauf der Grimoire-Zeremonie.
final class AssessmentViewModel: ObservableObject {

    enum Phase: Hashable {
        case intro
        case name
        case question(index: Int)
        case result
    }

    static let defaultSliderPosition: Double = 2

    @Published private(set) var phase: Phase = .intro
    @Published var playerName = ""
    @Published private(set) var answers: [Int: Answer] = [:]
    @Published private(set) var result: AssessmentResult?

    let questions: [Question]
    let loadErrorMessage: String?

    init(questions: [Question]? = nil) {
        if let questions = questions {
            self.questions = questions
            self.loadErrorMessage = nil
        } else {
            do {
                self.questions = try QuestionCatalog.load().questions
                self.loadErrorMessage = nil
            } catch {
                self.questions = []
                self.loadErrorMessage = "Die Fragen konnten nicht geladen werden: \(error)"
            }
        }
    }

    // MARK: - Abgeleitete Werte

    var trimmedName: String {
        playerName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var canConfirmName: Bool {
        !trimmedName.isEmpty
    }

    var currentIndex: Int? {
        if case .question(let index) = phase { return index }
        return nil
    }

    var currentQuestion: Question? {
        guard let index = currentIndex, questions.indices.contains(index) else { return nil }
        return questions[index]
    }

    var isLastQuestion: Bool {
        currentIndex == questions.count - 1
    }

    var progressText: String {
        guard let index = currentIndex else { return "" }
        return "Frage \(index + 1) von \(questions.count)"
    }
    
    /// Fortschritt zwischen 0.0 und 1.0 für den Fortschrittsbalken.
    var progress: Double {
        guard let index = currentIndex, !questions.isEmpty else { return 0 }
        return Double(index + 1) / Double(questions.count)
    }

    var canContinue: Bool {
        guard let question = currentQuestion else { return false }
        switch question.type {
        case .singleChoice: return answers[question.id] != nil
        case .slider:       return true
        }
    }

    func selectedOptionID(for question: Question) -> String? {
        if case .option(let id) = answers[question.id] { return id }
        return nil
    }

    func sliderPosition(for question: Question) -> Double {
        if case .sliderPosition(let position) = answers[question.id] { return position }
        return Self.defaultSliderPosition
    }

    // MARK: - Aktionen

    func startCeremony() {
        phase = .name
    }
    
    func goBack() {
        switch phase {
        case .name:
            phase = .intro
        case .question(let index):
            phase = index > 0 ? .question(index: index - 1) : .name
        case .intro, .result:
            break
        }
    }

    func confirmName() {
        guard canConfirmName, !questions.isEmpty else { return }
        phase = .question(index: 0)
    }

    func selectOption(_ option: AnswerOption, for question: Question) {
        answers[question.id] = .option(id: option.id)
    }

    func setSliderPosition(_ position: Double, for question: Question) {
        answers[question.id] = .sliderPosition(position)
    }

    func goToNextQuestion() {
        guard let index = currentIndex, let question = currentQuestion, canContinue else { return }

        // Wurde der Regler nicht bewegt, zählt die Mittelstellung.
        if question.type == .slider, answers[question.id] == nil {
            answers[question.id] = .sliderPosition(Self.defaultSliderPosition)
        }

        if index + 1 < questions.count {
            phase = .question(index: index + 1)
        } else {
            result = AssessmentScorer.score(questions: questions, answers: answers)
            phase = .result
        }
    }

    func restart() {
        answers = [:]
        result = nil
        playerName = ""
        phase = .intro
    }
}
