import SwiftUI

struct ResultView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel

    var body: some View {
        if let result = viewModel.result {
            VStack(spacing: 16) {
                Text("Das Grimoire von \(viewModel.trimmedName)")
                    .font(.headline)
                    .foregroundColor(.secondary)

                Image(systemName: result.mainAttribute.symbolName)
                    .font(.system(size: 64))

                Text(result.mainAttribute.displayName)
                    .font(.largeTitle)
                    .bold()

                Text(result.mainAttribute.traits)
                    .foregroundColor(.secondary)

                Text("Nebenattribut: \(result.secondaryAttribute.displayName)")
                    .font(.subheadline)

                VStack(spacing: 4) {
                    Label(result.cloverType.title, systemImage: "leaf.fill")
                        .font(.headline)
                    Text(result.cloverType.description)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }

                List(result.ranking) { entry in
                    HStack {
                        Label(entry.attribute.displayName, systemImage: entry.attribute.symbolName)
                        Spacer()
                        Text(entry.share.formatted(.percent.precision(.fractionLength(0))))
                    }
                }
                .listStyle(.plain)

                Button("Neu starten") {
                    viewModel.restart()
                }
                .buttonStyle(.bordered)
            }
            .padding()
        }
    }
}
