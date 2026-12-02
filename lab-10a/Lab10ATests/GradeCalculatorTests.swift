import XCTest
@testable import Lab10A

final class GradeCalculatorTests: XCTestCase {

    private let calculator = GradeCalculator()

    func testScoreOf95ReturnsGradeA() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 95),
            "A"
        )
    }

    func testScoreOf80ReturnsGradeB() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 80),
            "B"
        )
    }

    func testScoreOf70ReturnsGradeC() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 70),
            "C"
        )
    }

    func testScoreOf60ReturnsGradeD() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 60),
            "D"
        )
    }

    func testScoreOfZeroReturnsGradeF() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 0),
            "F"
        )
    }

    func testScoreOf100ReturnsGradeA() throws {
        XCTAssertEqual(
            try calculator.calculateGrade(for: 100),
            "A"
        )
    }

    func testNegativeScoreThrowsInvalidScoreError() {
        XCTAssertThrowsError(
            try calculator.calculateGrade(for: -1)
        ) { error in
            XCTAssertEqual(error as? GradeError, .invalidScore)
        }
    }

    func testScoreAbove100ThrowsInvalidScoreError() {
        XCTAssertThrowsError(
            try calculator.calculateGrade(for: 101)
        ) { error in
            XCTAssertEqual(error as? GradeError, .invalidScore)
        }
    }
}
