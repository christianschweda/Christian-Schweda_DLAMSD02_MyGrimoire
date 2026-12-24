import XCTest
@testable import MyGrimoire

final class AssessmentViewModelTests: XCTestCase {

    private var viewModel: AssessmentViewModel!

    override func setUpWithError() throws {
        let catalog = try QuestionCatalog.load()
        viewModel = AssessmentViewModel(questions: catalog.questions)
    }

    private func startQuestions() {
        viewModel.startCeremony()
        viewModel.playerName = "Asta"
        viewModel.confirmName()
    }

    func testNameWithOnlySpacesIsRejected() {
        viewModel.startCeremony()
        viewModel.playerName = "   "
        viewModel.confirmName()
        XCTAssertEqual(viewModel.phase, .name)
    }

    func testCannotContinueWithoutSelection() throws {
        startQuestions()
        let question = try XCTUnwrap(viewModel.currentQuestion)
        XCTAssertEqual(question.type, .singleChoice)
        XCTAssertFalse(viewModel.canContinue)
    }

    func testGoingBackKeepsAnswer() throws {
        startQuestions()
        let firstQuestion = try XCTUnwrap(viewModel.currentQuestion)
        let option = try XCTUnwrap(firstQuestion.options?.first)

        viewModel.selectOption(option, for: firstQuestion)
        viewModel.goToNextQuestion()
        XCTAssertEqual(viewModel.phase, .question(index: 1))

        viewModel.goBack()
        XCTAssertEqual(viewModel.phase, .question(index: 0))
        XCTAssertEqual(viewModel.selectedOptionID(for: firstQuestion), option.id)
    }

    func testGoingBackFromFirstQuestionKeepsName() {
        startQuestions()
        viewModel.goBack()
        XCTAssertEqual(viewModel.phase, .name)
        XCTAssertEqual(viewModel.playerName, "Asta")
    }

    func testRestartClearsEverything() throws {
        startQuestions()
        let firstQuestion = try XCTUnwrap(viewModel.currentQuestion)
        let option = try XCTUnwrap(firstQuestion.options?.first)
        viewModel.selectOption(option, for: firstQuestion)

        viewModel.restart()

        XCTAssertEqual(viewModel.phase, .intro)
        XCTAssertTrue(viewModel.answers.isEmpty)
        XCTAssertTrue(viewModel.playerName.isEmpty)
    }
}
