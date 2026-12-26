import SwiftUI

/// Gemeinsame Farben und Flächen der App.
enum Theme {
    static let backgroundTop = Color(red: 0.10, green: 0.06, blue: 0.22)
    static let backgroundBottom = Color(red: 0.02, green: 0.02, blue: 0.06)

    static var background: LinearGradient {
        LinearGradient(colors: [backgroundTop, backgroundBottom],
                       startPoint: .top,
                       endPoint: .bottom)
    }

    static let card = Color.white.opacity(0.08)
    static let cardSelected = Color.accentColor.opacity(0.22)
}

extension View {
    /// Legt den dunklen Verlauf der App hinter die View.
    func magicBackground() -> some View {
        frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Theme.background.ignoresSafeArea())
    }
}
