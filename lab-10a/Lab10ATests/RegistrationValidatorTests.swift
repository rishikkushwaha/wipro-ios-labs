import XCTest
@testable import Lab10A

final class RegistrationValidatorTests: XCTestCase {

    private let validator = RegistrationValidator()

    func testValidNameAndEmailPassValidation() {
        XCTAssertTrue(
            validator.validate(
                name: "Rishik",
                email: "rishik@example.com"
            )
        )
    }

    func testEmptyNameFailsValidation() {
        XCTAssertFalse(
            validator.validate(
                name: "",
                email: "rishik@example.com"
            )
        )
    }

    func testWhitespaceOnlyNameFailsValidation() {
        XCTAssertFalse(
            validator.validate(
                name: "   ",
                email: "rishik@example.com"
            )
        )
    }

    func testInvalidEmailWithoutAtSymbolFailsValidation() {
        XCTAssertFalse(
            validator.validate(
                name: "Rishik",
                email: "rishikexample.com"
            )
        )
    }

    func testEmailWithoutDomainExtensionFailsValidation() {
        XCTAssertFalse(
            validator.validate(
                name: "Rishik",
                email: "rishik@example"
            )
        )
    }

    func testEmailWithWhitespaceAroundItPassesValidation() {
        XCTAssertTrue(
            validator.validate(
                name: "Rishik",
                email: "  rishik@example.com  "
            )
        )
    }

    func testEmptyEmailFailsValidation() {
        XCTAssertFalse(
            validator.validate(
                name: "Rishik",
                email: ""
            )
        )
    }
}
