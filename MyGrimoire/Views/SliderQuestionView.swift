import SwiftUI

struct SliderQuestionView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    let question: Question

    private var position: Double {
        viewModel.sliderPosition(for: question)
    }

    /// Beschriftung für jede der fünf Positionen.
    private var labels: [String] {
        [
            question.scale?.minLabel ?? "",
            "Stimme eher nicht zu",
            "Teils, teils",
            "Stimme eher zu",
            question.scale?.maxLabel ?? ""
        ]
    }

    private var positionLabel: String {
        let index = min(max(Int(position.rounded()), 0), labels.count - 1)
        return labels[index]
    }

    var body: some View {
        VStack(spacing: 12) {
            Text(positionLabel)
                .font(.headline)
                .frame(maxWidth: .infinity)

            Slider(
                value: Binding(
                    get: { viewModel.sliderPosition(for: question) },
                    set: { viewModel.setSliderPosition($0, for: question) }
                ),
                in: 0...AssessmentScorer.sliderSteps,
                step: 1
            )
            .accessibilityValue(positionLabel)

            HStack {
                Text(question.scale?.minLabel ?? "")
                Spacer()
                Text(question.scale?.maxLabel ?? "")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.gray.opacity(0.12))
        .cornerRadius(12)
    }
}
