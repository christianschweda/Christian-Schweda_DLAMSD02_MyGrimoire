import SwiftUI

struct NameInputView: View {
    @EnvironmentObject private var viewModel: AssessmentViewModel
    @FocusState private var isNameFieldFocused: Bool

    var body: some View {
        VStack(spacing: 24) {
            HStack {
                Button {
                    viewModel.goBack()
                } label: {
                    Label("Zurück", systemImage: "chevron.left")
                }
                Spacer()
            }

            Spacer()

            Text("Wie heißt du?")
                .font(.title)
                .bold()

            Text("Dein Name erscheint später auf deinem Grimoire.")
                .foregroundColor(.secondary)

            TextField("Dein Name", text: $viewModel.playerName)
                .textFieldStyle(.roundedBorder)
                .textInputAutocapitalization(.words)
                .disableAutocorrection(true)
                .submitLabel(.done)
                .focused($isNameFieldFocused)
                .onSubmit {
                    viewModel.confirmName()
                }

            Spacer()

            Button("Weiter") {
                viewModel.confirmName()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .disabled(!viewModel.canConfirmName)
        }
        .padding()
        .onAppear {
            isNameFieldFocused = true
        }
    }
}
