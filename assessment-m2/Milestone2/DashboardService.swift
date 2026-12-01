import Foundation

enum DashboardError: Error, LocalizedError {
    case simulatedFailure

    var errorDescription: String? {
        "Unable to fetch dashboard information."
    }
}

struct DashboardData {
    let courses: [String]
    let announcements: [String]
}

struct DashboardService {

    static func fetchCourses() async throws -> [String] {
        try await Task.sleep(for: .seconds(3))
        try Task.checkCancellation()

        return [
            "Swift Programming",
            "iOS Development",
            "Concurrency"
        ]
    }

    static func fetchAnnouncements(
        shouldFail: Bool
    ) async throws -> [String] {

        try await Task.sleep(for: .seconds(3))
        try Task.checkCancellation()

        if shouldFail {
            throw DashboardError.simulatedFailure
        }

        return [
            "Milestone 2 submission",
            "Upcoming technical assessment"
        ]
    }

    static func fetchDashboard(
        shouldFail: Bool
    ) async throws -> DashboardData {

        async let courses = fetchCourses()
        async let announcements = fetchAnnouncements(
            shouldFail: shouldFail
        )

        let (courseResults, announcementResults) =
            try await (courses, announcements)

        return DashboardData(
            courses: courseResults,
            announcements: announcementResults
        )
    }
}
