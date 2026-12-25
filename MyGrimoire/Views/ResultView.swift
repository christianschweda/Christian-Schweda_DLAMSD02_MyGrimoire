import SwiftUI

struct ResultView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isRevealed = false
    @State private var shareImage: Image?

    var body: some View {
        if let result = viewModel.result {
            ScrollView {
                VStack(spacing: 24) {
                    Text("Dein Grimoire ist erschienen!")
                        .font(.title2)
                        .bold()

                    GrimoireView(ownerName: viewModel.trimmedName,
                                 attribute: result.mainAttribute,
                                 cloverType: result.cloverType)
                        .scaleEffect(isRevealed ? 1 : 0.4)
                        .rotation3DEffect(.degrees(isRevealed ? 0 : 90),
                                          axis: (x: 0, y: 1, z: 0))
                        .opacity(isRevealed ? 1 : 0)

                    attributeSection(for: result)
                    cloverSection(for: result)
                    chartSection(for: result)
                    actionButtons(for: result)
                }
                .padding()
            }
            .onAppear {
                reveal()
                shareImage = makeShareImage(for: result)
            }
        }
    }

    // MARK: - Abschnitte

    private func attributeSection(for result: AssessmentResult) -> some View {
        VStack(spacing: 8) {
            Label(result.mainAttribute.displayName, systemImage: result.mainAttribute.symbolName)
                .font(.largeTitle.bold())
                .foregroundColor(result.mainAttribute.color)

            Text(result.mainAttribute.traits)
                .foregroundColor(.secondary)

            Text(result.mainAttribute.summary)
                .multilineTextAlignment(.center)

            Text("Nebenattribut: \(result.secondaryAttribute.displayName)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }

    private func cloverSection(for result: AssessmentResult) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(result.cloverType.title, systemImage: "leaf.fill")
                .font(.headline)
            Text(result.cloverType.description)
                .font(.callout)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.gray.opacity(0.12))
        .cornerRadius(12)
    }

    private func chartSection(for result: AssessmentResult) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Deine Attribute")
                .font(.headline)
            AttributeChartView(ranking: result.ranking)
        }
    }

    private func actionButtons(for result: AssessmentResult) -> some View {
        VStack(spacing: 12) {
            if let shareImage = shareImage {
                ShareLink(item: shareImage,
                          subject: Text("Mein Grimoire"),
                          message: Text(shareText(for: result)),
                          preview: SharePreview("Mein Grimoire", image: shareImage)) {
                    Label("Grimoire teilen", systemImage: "square.and.arrow.up")
                }
                .buttonStyle(.borderedProminent)
            }

            Button("Neue Zeremonie") {
                viewModel.restart()
            }
            .buttonStyle(.bordered)
        }
    }

    // MARK: - Hilfsmethoden

    private func reveal() {
        if reduceMotion {
            isRevealed = true
        } else {
            withAnimation(.spring(response: 0.9, dampingFraction: 0.6).delay(0.2)) {
                isRevealed = true
            }
        }
    }

    private func shareText(for result: AssessmentResult) -> String {
        "Mein Grimoire: \(result.mainAttribute.displayName) mit Nebenattribut \(result.secondaryAttribute.displayName) (\(result.cloverType.title)). Welches Grimoire bekommst du?"
    }

    @MainActor
    private func makeShareImage(for result: AssessmentResult) -> Image? {
        let content = GrimoireView(ownerName: viewModel.trimmedName,
                                   attribute: result.mainAttribute,
                                   cloverType: result.cloverType)
            .padding(40)
            .background(Color.white)

        let renderer = ImageRenderer(content: content)
        renderer.scale = 3

        guard let uiImage = renderer.uiImage else { return nil }
        return Image(uiImage: uiImage)
    }
}
