import Foundation

/// Punkte eines Attributs im Ergebnis.
struct AttributePoints: Identifiable {
    let attribute: MagicAttribute
    let points: Double
    let maximumPoints: Double

    var id: MagicAttribute { attribute }

    /// Anteil an der Höchstpunktzahl zwischen 0 und 1.
    var share: Double {
        maximumPoints > 0 ? points / maximumPoints : 0
    }
}

/// Das Ergebnis des Self-Assessments.
struct AssessmentResult {
    /// Höchster erlaubter Abstand zwischen stärkstem und schwächstem Anteil für ein vierblättriges Grimoire.
    static let fourLeafMaximumSpread = 0.2
    /// Mindestanteil des Hauptattributs für ein fünfblättriges Grimoire.
    static let fiveLeafMinimumShare = 0.9

    /// Alle Attribute, sortiert nach Punkten (höchste zuerst).
    let ranking: [AttributePoints]

    init(totals: [MagicAttribute: Double],
         primaryCounts: [MagicAttribute: Int],
         maximumPoints: [MagicAttribute: Int]) {
        let order = MagicAttribute.allCases

        ranking = order
            .map { attribute in
                AttributePoints(attribute: attribute,
                                points: totals[attribute] ?? 0,
                                maximumPoints: Double(maximumPoints[attribute] ?? 0))
            }
            .sorted { lhs, rhs in
                // 1. Mehr Punkte gewinnen.
                if lhs.points != rhs.points {
                    return lhs.points > rhs.points
                }
                // 2. Bei Gleichstand: öfter erste Wahl gewinnt.
                let lhsPrimary = primaryCounts[lhs.attribute] ?? 0
                let rhsPrimary = primaryCounts[rhs.attribute] ?? 0
                if lhsPrimary != rhsPrimary {
                    return lhsPrimary > rhsPrimary
                }
                // 3. Sonst entscheidet die feste Reihenfolge.
                let lhsIndex = order.firstIndex(of: lhs.attribute) ?? 0
                let rhsIndex = order.firstIndex(of: rhs.attribute) ?? 0
                return lhsIndex < rhsIndex
            }
    }

    var mainAttribute: MagicAttribute {
        ranking[0].attribute
    }

    var secondaryAttribute: MagicAttribute {
        ranking[1].attribute
    }

    /// Abstand zwischen dem stärksten und dem schwächsten Anteil.
    var spread: Double {
        (ranking.first?.share ?? 0) - (ranking.last?.share ?? 0)
    }

    var cloverType: CloverType {
        if spread <= Self.fourLeafMaximumSpread {
            return .four
        }
        if ranking[0].share >= Self.fiveLeafMinimumShare {
            return .five
        }
        return .three
    }

    func points(for attribute: MagicAttribute) -> Double {
        ranking.first { $0.attribute == attribute }?.points ?? 0
    }
}
