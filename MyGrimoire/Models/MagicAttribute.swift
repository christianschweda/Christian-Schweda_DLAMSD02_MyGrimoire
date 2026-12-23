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
}
