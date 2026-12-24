import Foundation

/// Berechnet aus den Antworten die Punkte für jedes Attribut.
enum AssessmentScorer {
    /// Anzahl der Schritte des Schiebereglers (Positionen 0 bis 4).
    static let sliderSteps: Double = 4

    static func score(questions: [Question], answers: [Int: Answer]) -> AssessmentResult {
        var totals: [MagicAttribute: Double] = [:]

        for question in questions {
            guard let answer = answers[question.id] else { continue }
            for (score, factor) in weightedScores(for: question, answer: answer) {
                totals[score.attribute, default: 0] += Double(score.points) * factor
            }
        }
        return AssessmentResult(totals: totals)
    }

    /// Liefert die Punkte einer Antwort zusammen mit ihrem Anteil (0 bis 1).
    private static func weightedScores(for question: Question,
                                       answer: Answer) -> [(AttributeScore, Double)] {
        switch (question.type, answer) {
        case (.singleChoice, .option(let id)):
            guard let option = question.options?.first(where: { $0.id == id }) else { return [] }
            return option.scores.map { ($0, 1.0) }

        case (.slider, .sliderPosition(let position)):
            guard let scale = question.scale else { return [] }
            let share = position / sliderSteps
            return scale.lowScores.map { ($0, 1 - share) }
                + scale.highScores.map { ($0, share) }

        default:
            return []
        }
    }
}
