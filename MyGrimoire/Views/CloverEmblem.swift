import SwiftUI

/// Kleeblatt-Emblem mit drei, vier oder fünf Blättern.
struct CloverEmblem: View {
    let leafCount: Int

    var body: some View {
        ZStack {
            ForEach(0..<leafCount, id: \.self) { index in
                Image(systemName: "heart.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 34, height: 34)
                    .offset(y: -20)
                    .rotationEffect(.degrees(Double(index) / Double(leafCount) * 360))
            }
        }
        .frame(width: 90, height: 90)
    }
}
