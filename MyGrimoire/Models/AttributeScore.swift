import Foundation

/// Punkte, die eine Antwort einem Attribut gibt, z. B. „+2 Feuer“.
struct AttributeScore: Codable, Hashable {
    let attribute: MagicAttribute
    let points: Int
}
