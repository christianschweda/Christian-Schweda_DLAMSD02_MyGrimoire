import SwiftUI

/// Farben der Attribute. Sie liegen bei den Views, weil sie nur die Darstellung betreffen.
extension MagicAttribute {
    var color: Color {
        switch self {
        case .fire:     return .red
        case .water:    return .blue
        case .wind:     return .mint
        case .earth:    return .brown
        case .light:    return .yellow
        case .darkness: return .indigo
        }
    }

    /// Textfarbe auf dem Einband: dunkel auf hellem Gelb, sonst weiß.
    var onCoverColor: Color {
        self == .light ? .black : .white
    }
}
