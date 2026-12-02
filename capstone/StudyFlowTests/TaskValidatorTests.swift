import XCTest
@testable import StudyFlow

final class TaskValidatorTests: XCTestCase {

    func testValidTask() {
        let result = TaskValidator.validate(title: "Study Swift", subject: "iOS")
        if case .success = result {
            XCTAssertTrue(true)
        } else {
            XCTFail("Valid task was rejected")
        }
    }

    func testEmptyTitle() {
        let result = TaskValidator.validate(title: "", subject: "iOS")
        guard case .failure(.invalidTitle) = result else {
            XCTFail("Expected invalidTitle error")
            return
        }
    }

    func testShortTitle() {
        let result = TaskValidator.validate(title: "AB", subject: "iOS")
        guard case .failure(.invalidTitle) = result else {
            XCTFail("Expected invalidTitle error")
            return
        }
    }

    func testLongTitle() {
        let title = String(repeating: "A", count: 61)
        let result = TaskValidator.validate(title: title, subject: "iOS")
        guard case .failure(.invalidTitle) = result else {
            XCTFail("Expected invalidTitle error")
            return
        }
    }

    func testEmptySubject() {
        let result = TaskValidator.validate(title: "Study Swift", subject: " ")
        guard case .failure(.emptySubject) = result else {
            XCTFail("Expected emptySubject error")
            return
        }
    }

    func testTrimmingWhitespace() {
        let result = TaskValidator.validate(title: "  Swift  ", subject: "  iOS  ")
        if case .success = result {
            XCTAssertTrue(true)
        } else {
            XCTFail("Whitespace should be trimmed")
        }
    }
}
