import SwiftUI

struct SingleChoiceView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    let question: Question

    var body: some View {
        VStack(spacing: 12) {
            ForEach(question.options ?? []) { option in
                let isSelected = viewModel.selectedOptionID(for: question) == option.id

                Button {
                    viewModel.selectOption(option, for: question)
                } label: {
                    HStack(alignment: .top) {
                        Text(option.text)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                        Spacer(minLength: 12)
                        Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    }
                    .padding()
                    .background(isSelected ? Color.accentColor.opacity(0.2) : Color.gray.opacity(0.12))
                    .cornerRadius(12)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
