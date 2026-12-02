import XCTest
@testable import Lab10A

private struct FakeCourseService: CourseServiceProtocol {

    let result: Result<[Course], TestServiceError>

    func fetchCourses() throws -> [Course] {
        try result.get()
    }
}

private enum TestServiceError: Error {
    case failed
}

final class CourseViewModelTests: XCTestCase {

    func testLoadCoursesUpdatesViewModelWithSampleCourses() {
        let sampleCourses = [
            Course(
                id: 10,
                name: "Unit Testing",
                instructor: "Taylor"
            ),
            Course(
                id: 11,
                name: "Swift Testing",
                instructor: "Morgan"
            )
        ]

        let fakeService = FakeCourseService(
            result: .success(sampleCourses)
        )

        let viewModel = CourseViewModel(service: fakeService)

        viewModel.loadCourses()

        XCTAssertEqual(viewModel.courses, sampleCourses)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertNil(viewModel.errorMessage)
    }

    func testLoadCoursesHandlesServiceFailure() {
        let fakeService = FakeCourseService(
            result: .failure(.failed)
        )

        let viewModel = CourseViewModel(service: fakeService)

        viewModel.loadCourses()

        XCTAssertTrue(viewModel.courses.isEmpty)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Unable to load courses."
        )
    }

    func testLoadCoursesWithEmptyResultReturnsEmptyList() {
        let fakeService = FakeCourseService(
            result: .success([])
        )

        let viewModel = CourseViewModel(service: fakeService)

        viewModel.loadCourses()

        XCTAssertTrue(viewModel.courses.isEmpty)
        XCTAssertNil(viewModel.errorMessage)
    }
}
