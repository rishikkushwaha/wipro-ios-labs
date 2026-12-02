import XCTest

final class RegistrationUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false

        app = XCUIApplication()
        app.launch()
    }

    override func tearDownWithError() throws {
        app.terminate()
        app = nil
    }

    func testRegistrationWithValidDetailsDisplaysSuccess() {

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]
        let submitButton = app.buttons["registration.submit"]

        XCTAssertTrue(
            nameField.waitForExistence(timeout: 5),
            "Name field should appear."
        )

        XCTAssertTrue(emailField.exists)

        nameField.tap()
        nameField.typeText("Rishik")

        emailField.tap()
        emailField.typeText("rishik@example.com")

        submitButton.tap()

        let result = app.staticTexts["registration.result"]

        XCTAssertTrue(
            result.waitForExistence(timeout: 5),
            "Registration result should appear."
        )

        XCTAssertEqual(
            result.label,
            "Registration successful for Rishik!"
        )
    }

    func testRegistrationWithInvalidEmailDisplaysValidationError() {

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]
        let submitButton = app.buttons["registration.submit"]

        XCTAssertTrue(nameField.waitForExistence(timeout: 5))
        XCTAssertTrue(emailField.exists)

        nameField.tap()
        nameField.typeText("Rishik")

        emailField.tap()
        emailField.typeText("invalid-email")

        submitButton.tap()

        let result = app.staticTexts["registration.result"]

        XCTAssertTrue(
            result.waitForExistence(timeout: 5),
            "Validation result should appear."
        )

        XCTAssertEqual(
            result.label,
            "Please enter a valid email address."
        )
    }

    func testEmptyNameDisplaysValidationError() {

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]
        let submitButton = app.buttons["registration.submit"]

        XCTAssertTrue(
            nameField.waitForExistence(timeout: 5),
            "Name field should appear."
        )

        XCTAssertTrue(emailField.exists)

        nameField.tap()

        XCTAssertEqual(
            nameField.value as? String,
            "Enter your name",
            "Name field must be empty before submitting."
        )

        emailField.tap()
        emailField.typeText("rishik@example.com")

        submitButton.tap()

        let result = app.staticTexts["registration.result"]

        XCTAssertTrue(
            result.waitForExistence(timeout: 5),
            "Validation result should appear."
        )

        XCTAssertEqual(
            result.label,
            "Please enter your name.",
            "Empty name should display a validation error."
        )
    }

    func testResetButtonClearsRegistrationForm() {

        let nameField = app.textFields["registration.name"]
        let emailField = app.textFields["registration.email"]

        XCTAssertTrue(nameField.waitForExistence(timeout: 5))

        nameField.tap()
        nameField.typeText("Rishik")

        emailField.tap()
        emailField.typeText("rishik@example.com")

        app.buttons["registration.submit"].tap()

        let result = app.staticTexts["registration.result"]

        XCTAssertTrue(result.waitForExistence(timeout: 5))

        app.buttons["registration.reset"].tap()

        XCTAssertEqual(
            nameField.value as? String,
            "Enter your name"
        )

        XCTAssertEqual(
            emailField.value as? String,
            "Enter your email"
        )

        XCTAssertFalse(result.exists)
    }
}
