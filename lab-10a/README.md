# Lab 10A - XCTest Unit Tests

## R1 - Test Target

The Xcode project contains:
- Lab10A application target
- Lab10ATests unit-test target

The test target uses XCTest and imports the application module
using @testable import Lab10A.

## R2 - Required Tests

### Grade Calculation
Tests cover:
- Grade A, B, C, D and F.
- Minimum score of 0.
- Maximum score of 100.
- Negative scores.
- Scores greater than 100.

### Form Validation
Tests cover:
- Valid name and email.
- Empty name.
- Whitespace-only name.
- Invalid email without @.
- Email without a domain extension.
- Whitespace around email.
- Empty email.

### View Model Operation
Tests cover:
- Loading sample courses successfully.
- Handling a service failure.
- Receiving an empty course list.

## R3 - Test Coverage

Normal cases:
- Valid grade calculations.
- Valid registration details.
- Successful course loading.

Boundary cases:
- Scores of 0 and 100.
- Grade thresholds.

Invalid cases:
- Negative and greater-than-100 scores.
- Missing name or email.
- Invalid email format.
- Failed course service.

## R4 - Test Naming and Assertions

Test names describe the expected behavior.

Examples:
- testScoreOf95ReturnsGradeA
- testEmptyNameFailsValidation
- testLoadCoursesHandlesServiceFailure

Assertions include:
- XCTAssertEqual
- XCTAssertTrue
- XCTAssertFalse
- XCTAssertNil
- XCTAssertThrowsError

## R5 - Fake Service

CourseViewModel depends on CourseServiceProtocol.

FakeCourseService supplies predetermined success,
failure and empty results.

The tests do not call a live API or require an internet
connection.

## Running Tests

Use Xcode's Test action or:

xcodebuild test \
-project Lab10A.xcodeproj \
-scheme Lab10A \
-destination 'platform=iOS Simulator,name=iPhone 17' \
-derivedDataPath build \
CODE_SIGNING_ALLOWED=NO
