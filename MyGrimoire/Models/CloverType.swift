import Foundation

/// Die Art des Grimoires, erkennbar an der Zahl der Kleeblätter.
enum CloverType: Int {
    case three = 3
    case four = 4
    case five = 5

    var leafCount: Int { rawValue }

    var title: String {
        switch self {
        case .three: return "Dreiblättriges Grimoire"
        case .four:  return "Vierblättriges Grimoire"
        case .five:  return "Fünfblättriges Grimoire"
        }
    }

    var description: String {
        switch self {
        case .three:
            return "Das klassische Grimoire. Seine drei Blätter stehen für Glaube, Hoffnung und Liebe."
        case .four:
            return "Sehr selten! Dein Profil ist so ausgeglichen, dass in dir ein wenig von jedem Attribut steckt. Das vierte Blatt steht für Glück."
        case .five:
            return "Äußerst selten! Ein einziges Attribut bestimmt dich fast vollständig. Der Legende nach schlummert im fünften Blatt eine dunkle Macht."
        }
    }
}
