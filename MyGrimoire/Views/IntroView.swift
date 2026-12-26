import SwiftUI

struct IntroView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isGlowing = false

    var body: some View {
        VStack(spacing: 16) {
            ScrollView {
                VStack(spacing: 24) {
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: 72))
                        .foregroundColor(.accentColor)
                        .shadow(color: Color.accentColor.opacity(isGlowing ? 0.9 : 0.3),
                                radius: isGlowing ? 24 : 8)
                        .padding(.top, 40)
                        .accessibilityHidden(true)

                    VStack(spacing: 6) {
                        Text("MyGrimoire")
                            .font(.largeTitle.bold())
                        Text("Die Grimoire-Zeremonie")
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }

                    Text("Im Grimoire-Turm erhält jede junge Magierin und jeder junge Magier ein eigenes Zauberbuch. Finde heraus, welches Magie-Attribut am besten zu deiner Persönlichkeit passt.")
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)

                    VStack(alignment: .leading, spacing: 12) {
                        Label("\(viewModel.questions.count) Fragen zu deiner Persönlichkeit",
                              systemImage: "questionmark.circle")
                        Label("Dauer: etwa 3 Minuten", systemImage: "clock")
                        Label("Ergebnis: dein Magie-Attribut und dein eigenes Grimoire",
                              systemImage: "sparkles")
                    }
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Theme.card)
                    .cornerRadius(12)
                }
            }

            Button("Zeremonie beginnen") {
                viewModel.startCeremony()
            }
            .buttonStyle(MagicButtonStyle())

            Text("Fanprojekt, nicht offiziell mit „Black Clover“ verbunden.")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
        .padding()
        .onAppear(perform: startGlow)
    }

    private func startGlow() {
        guard !reduceMotion else { return }
        withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
            isGlowing = true
        }
    }
}
