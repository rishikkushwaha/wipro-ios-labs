import Foundation

protocol CourseServiceProtocol {
    func fetchCourses() throws -> [Course]
}

struct SampleCourseService: CourseServiceProtocol {
    func fetchCourses() throws -> [Course] {
        Course.samples
    }
}

final class CourseViewModel: ObservableObject {

    @Published private(set) var courses: [Course] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let service: CourseServiceProtocol

    init(service: CourseServiceProtocol = SampleCourseService()) {
        self.service = service
    }

    func loadCourses() {
        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            courses = try service.fetchCourses()
        } catch {
            courses = []
            errorMessage = "Unable to load courses."
        }
    }
}
