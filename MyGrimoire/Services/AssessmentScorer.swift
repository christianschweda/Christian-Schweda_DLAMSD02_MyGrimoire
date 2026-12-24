import Foundation

/// Berechnet aus den Antworten die Punkte für jedes Attribut.
enum AssessmentScorer {
    /// Anzahl der Schritte des Schiebereglers (Positionen 0 bis 4).
    static let sliderSteps: Double = 4

    static func score(questions: [Question], answers: [Int: Answer]) -> AssessmentResult {
        var totals: [MagicAttribute: Double] = [:]
        var primaryCounts: [MagicAttribute: Int] = [:]

        for question in questions {
            guard let answer = answers[question.id] else { continue }

            for (score, factor) in weightedScores(for: question, answer: answer) {
                totals[score.attribute, default: 0] += Double(score.points) * factor
            }
            if let primary = primaryAttribute(for: question, answer: answer) {
                primaryCounts[primary, default: 0] += 1
            }
        }

        let maximumPoints = Dictionary(uniqueKeysWithValues: MagicAttribute.allCases.map { attribute in
            (attribute, questions.reduce(0) { $0 + $1.maximumPoints(for: attribute) })
        })

        return AssessmentResult(totals: totals,
                                primaryCounts: primaryCounts,
                                maximumPoints: maximumPoints)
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

    /// Das Attribut, das bei einer Antwort klar im Vordergrund steht.
    /// Bei der Mittelstellung des Schiebereglers gibt es keines.
    private static func primaryAttribute(for question: Question,
                                         answer: Answer) -> MagicAttribute? {
        let scores: [AttributeScore]

        switch (question.type, answer) {
        case (.singleChoice, .option(let id)):
            guard let option = question.options?.first(where: { $0.id == id }) else { return nil }
            scores = option.scores

        case (.slider, .sliderPosition(let position)):
            let middle = sliderSteps / 2
            guard let scale = question.scale, position != middle else { return nil }
            scores = position > middle ? scale.highScores : scale.lowScores

        default:
            return nil
        }

        return scores.max { $0.points < $1.points }?.attribute
    }
}
