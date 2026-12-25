import SwiftUI

/// Kleeblatt-Emblem mit drei, vier oder fünf Blättern.
struct CloverEmblem: View {
    let leafCount: Int

    /// Größe eines Blattes. Bei fünf Blättern kleiner, damit sie sich nicht überdecken.
    private var leafSize: CGFloat {
        leafCount >= 5 ? 30 : 34
    }

    /// Abstand eines Blattes zur Mitte. Bei fünf Blättern größer, damit mehr Platz ist.
    private var leafOffset: CGFloat {
        leafCount >= 5 ? 23 : 20
    }

    var body: some View {
        ZStack {
            ForEach(0..<leafCount, id: \.self) { index in
                Image(systemName: "heart.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: leafSize, height: leafSize)
                    .offset(y: -leafOffset)
                    .rotationEffect(.degrees(Double(index) / Double(leafCount) * 360))
            }
        }
        .frame(width: 90, height: 90)
    }
}

struct CloverEmblem_Previews: PreviewProvider {
    static var previews: some View {
        HStack(spacing: 24) {
            CloverEmblem(leafCount: 3)
            CloverEmblem(leafCount: 4)
            CloverEmblem(leafCount: 5)
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
