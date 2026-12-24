import Foundation

/// Die Antwort auf eine Frage.
enum Answer: Equatable {
    /// Gewählte Antwortmöglichkeit bei einer Einfachauswahl
    case option(id: String)
    /// Position des Schiebereglers von 0 (gar nicht) bis 4 (voll)
    case sliderPosition(Double)
}
