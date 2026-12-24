import SwiftUI

struct IntroView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "book.closed.fill")
                .font(.system(size: 64))

            Text("MyGrimoire")
                .font(.largeTitle)
                .bold()

            Text("Im Grimoire-Turm erhält jede junge Magierin und jeder junge Magier ein eigenes Zauberbuch. Beantworte \(viewModel.questions.count) Fragen zu deiner Persönlichkeit und finde heraus, welches Magie-Attribut am besten zu dir passt.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)

            Text("Dauer: etwa 3 Minuten")
                .font(.footnote)
                .foregroundColor(.secondary)

            Spacer()

            Button("Zeremonie beginnen") {
                viewModel.startCeremony()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}
