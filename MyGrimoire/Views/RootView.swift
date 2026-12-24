import SwiftUI

struct RootView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel

    var body: some View {
        if let message = viewModel.loadErrorMessage {
            Text(message)
                .padding()
        } else {
            switch viewModel.phase {
            case .intro:
                IntroView()
            case .name:
                NameInputView()
            case .question:
                if let question = viewModel.currentQuestion {
                    QuestionScreen(question: question)
                }
            case .result:
                ResultView()
            }
        }
    }
}
