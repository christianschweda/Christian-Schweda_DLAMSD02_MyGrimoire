import Foundation

/// Die Art einer Frage.
enum QuestionType: String, Codable {
    case singleChoice
    case slider
}

/// Eine Antwortmöglichkeit bei einer Einfachauswahl.
struct AnswerOption: Codable, Identifiable, Hashable {
    let id: String
    let text: String
    let scores: [AttributeScore]
}

/// Die Skala eines Schiebereglers mit den Punkten für beide Enden.
struct SliderScale: Codable, Hashable {
    let minLabel: String
    let maxLabel: String
    let lowScores: [AttributeScore]
    let highScores: [AttributeScore]
}

/// Eine Frage des Self-Assessments.
struct Question: Codable, Identifiable, Hashable {
    let id: Int
    let type: QuestionType
    let text: String
    let options: [AnswerOption]?   // nur bei Einfachauswahl
    let scale: SliderScale?        // nur bei Schieberegler

    /// Prüft, ob die Frage zu ihrem Typ passt.
    var isValid: Bool {
        switch type {
        case .singleChoice:
            return (options?.count ?? 0) >= 2 && scale == nil
        case .slider:
            return scale != nil && options == nil
        }
    }

    /// Alle möglichen Punktevergaben: je Antwort bzw. beide Enden des Schiebereglers.
    var scoreGroups: [[AttributeScore]] {
        switch type {
        case .singleChoice:
            return options?.map(\.scores) ?? []
        case .slider:
            guard let scale = scale else { return [] }
            return [scale.lowScores, scale.highScores]
        }
    }

    /// Höchste Punktzahl, die diese Frage einem Attribut geben kann.
    func maximumPoints(for attribute: MagicAttribute) -> Int {
        scoreGroups
            .map { group in
                group
                    .filter { $0.attribute == attribute }
                    .reduce(0) { $0 + $1.points }
            }
            .max() ?? 0
    }
}
