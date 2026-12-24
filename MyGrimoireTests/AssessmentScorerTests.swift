import XCTest
@testable import MyGrimoire

final class AssessmentScorerTests: XCTestCase {

    // MARK: - Hilfsmethoden für Testfragen

    private func score(_ attribute: MagicAttribute, _ points: Int) -> AttributeScore {
        AttributeScore(attribute: attribute, points: points)
    }

    private func choiceQuestion(id: Int, options: [[AttributeScore]]) -> Question {
        let answerOptions = options.enumerated().map { index, scores in
            AnswerOption(id: "\(id)-\(index)", text: "Antwort \(index)", scores: scores)
        }
        return Question(id: id, type: .singleChoice, text: "Frage \(id)",
                        options: answerOptions, scale: nil)
    }

    private func sliderQuestion(id: Int, low: [AttributeScore], high: [AttributeScore]) -> Question {
        let scale = SliderScale(minLabel: "gar nicht", maxLabel: "voll",
                                lowScores: low, highScores: high)
        return Question(id: id, type: .slider, text: "Frage \(id)", options: nil, scale: scale)
    }

    /// Eine Frage mit sechs Antworten, von denen jede genau ein Attribut stärkt.
    private func oneAttributePerOptionQuestion(id: Int) -> Question {
        choiceQuestion(id: id, options: MagicAttribute.allCases.map { [score($0, 2)] })
    }

    private func optionID(of attribute: MagicAttribute, in question: Question) -> String {
        question.options?.first { $0.scores.first?.attribute == attribute }?.id ?? ""
    }

    // MARK: - Punktevergabe

    func testSingleChoiceAddsPointsOfChosenOption() {
        let question = choiceQuestion(id: 1, options: [
            [score(.fire, 2), score(.wind, 1)],
            [score(.water, 2)]
        ])
        let result = AssessmentScorer.score(questions: [question],
                                            answers: [1: .option(id: "1-0")])

        XCTAssertEqual(result.points(for: .fire), 2)
        XCTAssertEqual(result.points(for: .wind), 1)
        XCTAssertEqual(result.points(for: .water), 0)
    }

    func testSliderSplitsPointsByPosition() {
        let question = sliderQuestion(id: 1, low: [score(.earth, 2)], high: [score(.fire, 2)])

        let quarter = AssessmentScorer.score(questions: [question],
                                             answers: [1: .sliderPosition(1)])
        XCTAssertEqual(quarter.points(for: .earth), 1.5)
        XCTAssertEqual(quarter.points(for: .fire), 0.5)

        let middle = AssessmentScorer.score(questions: [question],
                                            answers: [1: .sliderPosition(2)])
        XCTAssertEqual(middle.points(for: .earth), 1)
        XCTAssertEqual(middle.points(for: .fire), 1)
    }

    // MARK: - Haupt- und Nebenattribut

    func testMainAndSecondaryAttribute() {
        let first = oneAttributePerOptionQuestion(id: 1)
        let second = oneAttributePerOptionQuestion(id: 2)
        let third = oneAttributePerOptionQuestion(id: 3)

        let result = AssessmentScorer.score(
            questions: [first, second, third],
            answers: [1: .option(id: optionID(of: .water, in: first)),
                      2: .option(id: optionID(of: .water, in: second)),
                      3: .option(id: optionID(of: .light, in: third))]
        )

        XCTAssertEqual(result.mainAttribute, .water)
        XCTAssertEqual(result.secondaryAttribute, .light)
    }

    func testTieIsBrokenByPrimaryChoices() {
        // Feuer: 2 Punkte aus einer Antwort. Wasser: 2 Punkte aus zwei Antworten.
        let questions = [
            choiceQuestion(id: 1, options: [[score(.fire, 2)]]),
            choiceQuestion(id: 2, options: [[score(.water, 1)]]),
            choiceQuestion(id: 3, options: [[score(.water, 1)]])
        ]
        let result = AssessmentScorer.score(
            questions: questions,
            answers: [1: .option(id: "1-0"), 2: .option(id: "2-0"), 3: .option(id: "3-0")]
        )

        XCTAssertEqual(result.points(for: .fire), result.points(for: .water))
        XCTAssertEqual(result.mainAttribute, .water, "Wasser war öfter erste Wahl.")
    }

    // MARK: - Kleeblatt

    func testBalancedProfileGivesFourLeaves() {
        let question = choiceQuestion(id: 1, options: [
            MagicAttribute.allCases.map { score($0, 1) },
            [score(.fire, 1)]
        ])
        let result = AssessmentScorer.score(questions: [question],
                                            answers: [1: .option(id: "1-0")])

        XCTAssertEqual(result.cloverType, .four)
    }

    func testOneSidedProfileGivesFiveLeaves() {
        let question = oneAttributePerOptionQuestion(id: 1)
        let result = AssessmentScorer.score(
            questions: [question],
            answers: [1: .option(id: optionID(of: .darkness, in: question))]
        )

        XCTAssertEqual(result.mainAttribute, .darkness)
        XCTAssertEqual(result.cloverType, .five)
    }

    func testMixedProfileGivesThreeLeaves() {
        let first = oneAttributePerOptionQuestion(id: 1)
        let second = oneAttributePerOptionQuestion(id: 2)
        let result = AssessmentScorer.score(
            questions: [first, second],
            answers: [1: .option(id: optionID(of: .fire, in: first)),
                      2: .option(id: optionID(of: .wind, in: second))]
        )

        XCTAssertEqual(result.cloverType, .three)
    }

    // MARK: - Echter Fragenkatalog

    func testAnsweringEverythingForFireGivesFiveLeafFireGrimoire() throws {
        let questions = try QuestionCatalog.load().questions
        var answers: [Int: Answer] = [:]

        for question in questions {
            switch question.type {
            case .singleChoice:
                let best = question.options?.max { lhs, rhs in
                    firePoints(in: lhs.scores) < firePoints(in: rhs.scores)
                }
                answers[question.id] = .option(id: best?.id ?? "")
            case .slider:
                let scale = try XCTUnwrap(question.scale)
                let towardsHigh = firePoints(in: scale.highScores) >= firePoints(in: scale.lowScores)
                answers[question.id] = .sliderPosition(towardsHigh ? AssessmentScorer.sliderSteps : 0)
            }
        }

        let result = AssessmentScorer.score(questions: questions, answers: answers)
        XCTAssertEqual(result.mainAttribute, .fire)
        XCTAssertEqual(result.cloverType, .five)
    }

    private func firePoints(in scores: [AttributeScore]) -> Int {
        scores.filter { $0.attribute == .fire }.reduce(0) { $0 + $1.points }
    }
}
