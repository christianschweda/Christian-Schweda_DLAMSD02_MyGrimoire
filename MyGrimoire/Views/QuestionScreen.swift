import SwiftUI

struct QuestionScreen: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    let question: Question

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text(viewModel.progressText)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Text(question.text)
                .font(.title2)
                .bold()

            switch question.type {
            case .singleChoice:
                SingleChoiceView(question: question)
            case .slider:
                SliderQuestionView(question: question)
            }

            Spacer()

            Button(viewModel.isLastQuestion ? "Grimoire erhalten" : "Weiter") {
                viewModel.goToNextQuestion()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .frame(maxWidth: .infinity)
            .disabled(!viewModel.canContinue)
        }
        .padding()
    }
}
