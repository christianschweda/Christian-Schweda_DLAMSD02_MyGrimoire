import SwiftUI

struct SliderQuestionView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    let question: Question

    var body: some View {
        VStack(spacing: 8) {
            Slider(
                value: Binding(
                    get: { viewModel.sliderPosition(for: question) },
                    set: { viewModel.setSliderPosition($0, for: question) }
                ),
                in: 0...AssessmentScorer.sliderSteps,
                step: 1
            )

            HStack {
                Text(question.scale?.minLabel ?? "")
                Spacer()
                Text(question.scale?.maxLabel ?? "")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
    }
}
