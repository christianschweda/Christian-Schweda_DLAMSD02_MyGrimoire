import SwiftUI

struct RootView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel

    var body: some View {
        Group {
            if let message = viewModel.loadErrorMessage {
                Text(message)
                    .padding()
            } else {
                ZStack {
                    currentScreen
                        .id(viewModel.phase)
                        .transition(.opacity)
                }
                .animation(.easeInOut(duration: 0.25), value: viewModel.phase)
            }
        }
        .magicBackground()
    }

    @ViewBuilder
    private var currentScreen: some View {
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
