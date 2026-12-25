import SwiftUI

struct QuestionScreen: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    @State private var isCancelDialogShown = false
    let question: Question

    var body: some View {
        VStack(spacing: 16) {
            header

            ProgressView(value: viewModel.progress)

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text(viewModel.progressText)
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    Text(question.text)
                        .font(.title2)
                        .bold()
                        .fixedSize(horizontal: false, vertical: true)

                    switch question.type {
                    case .singleChoice:
                        SingleChoiceView(question: question)
                    case .slider:
                        SliderQuestionView(question: question)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            Button(viewModel.isLastQuestion ? "Grimoire erhalten" : "Weiter") {
                viewModel.goToNextQuestion()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .frame(maxWidth: .infinity)
            .disabled(!viewModel.canContinue)
        }
        .padding()
        .confirmationDialog("Zeremonie abbrechen?",
                            isPresented: $isCancelDialogShown,
                            titleVisibility: .visible) {
            Button("Abbrechen und neu starten", role: .destructive) {
                viewModel.restart()
            }
            Button("Weitermachen", role: .cancel) { }
        } message: {
            Text("Deine bisherigen Antworten gehen dabei verloren.")
        }
    }

    private var header: some View {
        HStack {
            Button {
                viewModel.goBack()
            } label: {
                Label("Zurück", systemImage: "chevron.left")
            }

            Spacer()

            Button {
                isCancelDialogShown = true
            } label: {
                Image(systemName: "xmark")
            }
            .accessibilityLabel("Zeremonie abbrechen")
        }
    }
}
