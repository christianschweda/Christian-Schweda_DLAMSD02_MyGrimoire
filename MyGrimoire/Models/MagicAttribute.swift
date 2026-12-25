import Foundation

/// Die sechs Magie-Attribute, die als Ergebnis des Tests möglich sind.
enum MagicAttribute: String, Codable, CaseIterable, Identifiable {
    case fire
    case water
    case wind
    case earth
    case light
    case darkness

    var id: Self { self }

    /// Name, der in der App angezeigt wird.
    var displayName: String {
        switch self {
        case .fire:     return "Feuer"
        case .water:    return "Wasser"
        case .wind:     return "Wind"
        case .earth:    return "Erde"
        case .light:    return "Licht"
        case .darkness: return "Dunkelheit"
        }
    }

    /// SF Symbol für das Attribut.
    var symbolName: String {
        switch self {
        case .fire:     return "flame.fill"
        case .water:    return "drop.fill"
        case .wind:     return "wind"
        case .earth:    return "mountain.2.fill"
        case .light:    return "sun.max.fill"
        case .darkness: return "moon.stars.fill"
        }
    }

    /// Typische Eigenschaften, die zu dem Attribut passen.
    var traits: String {
        switch self {
        case .fire:     return "leidenschaftlich, impulsiv, mitreißend"
        case .water:    return "ruhig, anpassungsfähig, einfühlsam"
        case .wind:     return "freiheitsliebend, spontan, neugierig"
        case .earth:    return "beständig, zuverlässig, geduldig"
        case .light:    return "idealistisch, ehrgeizig, gerecht"
        case .darkness: return "nachdenklich, unabhängig, geheimnisvoll"
        }
    }
    /// Kurze Beschreibung für den Ergebnisbildschirm.
    var summary: String {
        switch self {
        case .fire:
            return "Du brennst für deine Ziele und reißt andere mit. Manchmal handelst du schneller, als du denkst, doch genau diese Energie macht dich stark."
        case .water:
            return "Du bleibst ruhig, wenn es stürmisch wird, und spürst, was andere brauchen. Du passt dich an, ohne dich selbst zu verlieren."
        case .wind:
            return "Du brauchst Freiheit und neue Eindrücke. Du bist spontan, neugierig und findest Wege, an die andere nicht denken."
        case .earth:
            return "Auf dich ist Verlass. Du arbeitest geduldig auf deine Ziele hin und gibst anderen Halt."
        case .light:
            return "Du hast klare Ideale und willst etwas bewegen. Gerechtigkeit ist dir wichtig, und du gehst mit gutem Beispiel voran."
        case .darkness:
            return "Du denkst gründlich nach, bevor du handelst, und gehst gern deinen eigenen Weg. Nicht alle verstehen dich sofort, doch wer dich kennt, schätzt deine Tiefe."
        }
    }
}
