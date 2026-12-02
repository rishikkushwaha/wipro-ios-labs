# Lab 10B - UI Automation with XCUITest

## Project Targets

The project contains two targets:

1. Lab10B - iOS application.
2. Lab10BUITests - UI automation test target.

## R1 - Application Launch and Form Submission

The UI test launches the application using XCUIApplication.

It enters registration details, submits the form and
checks the visible success message.

Test:
testRegistrationWithValidDetailsDisplaysSuccess

## R2 - Accessibility Identifiers

The application defines these identifiers:

- registration.name
- registration.email
- registration.submit
- registration.result
- registration.reset

They allow tests to locate UI elements reliably.

## R3 - Validation and Empty Input

The tests cover:

- Valid registration.
- Invalid email.
- Empty name.
- Resetting the registration form.

## R4 - Waiting for Elements

The test suite uses:

waitForExistence(timeout:)

This waits for expected UI elements instead of relying
on arbitrary fixed sleeps.

## R5 - Unit Testing vs UI Testing

### Unit Testing

Unit testing verifies individual functions, classes or
components independently.

Examples:
- GradeCalculatorTests
- RegistrationValidatorTests
- CourseViewModelTests

Unit tests generally run quickly and do not need to
launch the complete application interface.

### UI Testing

UI testing verifies application behaviour through its
actual user interface.

XCUITest simulates user actions such as:
- Launching the application.
- Entering text.
- Tapping buttons.
- Checking visible messages.
- Verifying navigation and interaction.

### Main Difference

Unit tests verify internal application logic.

UI tests verify that application features work correctly
from the user's perspective.

## Running Tests

xcodebuild test \
-project Lab10B.xcodeproj \
-scheme Lab10B \
-destination 'platform=iOS Simulator,name=iPhone 17' \
-derivedDataPath build \
CODE_SIGNING_ALLOWED=NO
