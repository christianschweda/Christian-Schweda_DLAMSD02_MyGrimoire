import Foundation

/// Punkte eines Attributs im Ergebnis.
struct AttributePoints: Identifiable {
    let attribute: MagicAttribute
    let points: Double

    var id: MagicAttribute { attribute }
}

/// Das Ergebnis des Self-Assessments.
struct AssessmentResult {
    /// Alle Attribute, sortiert nach Punkten (höchste zuerst).
    let ranking: [AttributePoints]

    init(totals: [MagicAttribute: Double]) {
        ranking = MagicAttribute.allCases
            .map { AttributePoints(attribute: $0, points: totals[$0] ?? 0) }
            .sorted { $0.points > $1.points }
    }

    var mainAttribute: MagicAttribute {
        ranking[0].attribute
    }
}
