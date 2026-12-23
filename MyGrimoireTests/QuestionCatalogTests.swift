import XCTest
@testable import MyGrimoire

final class QuestionCatalogTests: XCTestCase {

    private var catalog: QuestionCatalog!

    override func setUpWithError() throws {
        catalog = try QuestionCatalog.load()
    }

    func testCatalogContainsQuestions() {
        XCTAssertFalse(catalog.questions.isEmpty)
    }

    func testQuestionIDsAreUnique() {
        let ids = catalog.questions.map(\.id)
        XCTAssertEqual(Set(ids).count, ids.count, "Mindestens eine Fragen-ID ist doppelt.")
    }

    func testEveryQuestionMatchesItsType() {
        for question in catalog.questions {
            XCTAssertTrue(question.isValid, "Frage \(question.id) passt nicht zu ihrem Typ.")
        }
    }

    func testEveryAnswerGivesPoints() {
        for question in catalog.questions {
            for group in question.scoreGroups {
                XCTAssertFalse(group.isEmpty, "Frage \(question.id) hat eine Antwort ohne Punkte.")
                XCTAssertTrue(group.allSatisfy { $0.points > 0 })
            }
        }
    }

    func testAllAttributesHaveEqualChances() {
        let maxima = MagicAttribute.allCases.map { catalog.maximumPoints(for: $0) }
        XCTAssertEqual(Set(maxima).count, 1, "Höchstpunktzahlen sind ungleich: \(maxima)")
    }
}
