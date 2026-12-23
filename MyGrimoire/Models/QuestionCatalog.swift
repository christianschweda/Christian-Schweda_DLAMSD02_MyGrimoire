import Foundation

/// Alle Fragen des Self-Assessments.
struct QuestionCatalog {
    let questions: [Question]

    /// Lädt den Fragenkatalog aus der JSON-Datei im App-Bundle.
    static func load(from bundle: Bundle = .main,
                     fileName: String = "questions") throws -> QuestionCatalog {
        let questions = try bundle.decode([Question].self, from: fileName)
        return QuestionCatalog(questions: questions)
    }

    /// Höchste Punktzahl, die ein Attribut über alle Fragen erreichen kann.
    func maximumPoints(for attribute: MagicAttribute) -> Int {
        questions.reduce(0) { total, question in
            total + question.maximumPoints(for: attribute)
        }
    }
}
