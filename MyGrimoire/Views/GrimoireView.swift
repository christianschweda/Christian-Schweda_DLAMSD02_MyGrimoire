import SwiftUI

/// Der gezeichnete Einband des Grimoires.
struct GrimoireView: View {
    let ownerName: String
    let attribute: MagicAttribute
    let cloverType: CloverType

    private let coverShape = RoundedRectangle(cornerRadius: 16)

    var body: some View {
        ZStack(alignment: .leading) {
            coverShape
                .fill(
                    LinearGradient(colors: [attribute.color, attribute.color.opacity(0.6)],
                                   startPoint: .topLeading,
                                   endPoint: .bottomTrailing)
                )

            // Buchrücken
            Rectangle()
                .fill(Color.black.opacity(0.25))
                .frame(width: 18)

            VStack(spacing: 16) {
                Image(systemName: attribute.symbolName)
                    .font(.title2)

                CloverEmblem(leafCount: cloverType.leafCount)

                VStack(spacing: 4) {
                    Text(attribute.displayName.uppercased())
                        .font(.headline)
                        .tracking(2)
                    Text(ownerName)
                        .font(.subheadline)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                }
            }
            .foregroundColor(attribute.onCoverColor)
            .padding(.leading, 18)
            .padding(.horizontal, 12)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(width: 200, height: 270)
        .clipShape(coverShape)
        .overlay(
            coverShape
                .stroke(attribute.onCoverColor.opacity(0.4), lineWidth: 2)
                .padding(6)
        )
        .shadow(color: attribute.color.opacity(0.5), radius: 16, y: 8)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Grimoire von \(ownerName): \(attribute.displayName), \(cloverType.title)")
    }
}

struct GrimoireView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            GrimoireView(ownerName: "Asta", attribute: .darkness, cloverType: .five)
            GrimoireView(ownerName: "Yuno", attribute: .wind, cloverType: .four)
            GrimoireView(ownerName: "Noelle", attribute: .light, cloverType: .three)
        }
        .padding(40)
        .previewLayout(.sizeThatFits)
    }
}
