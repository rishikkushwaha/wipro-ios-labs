import XCTest
@testable import StudyFlow

final class TaskServiceTests: XCTestCase {

    private func makeService() -> (TaskService, UserDefaults, String) {
        let suite = "StudyFlowTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suite)!
        let key = "tasks"
        return (TaskService(defaults: defaults, storageKey: key), defaults, suite)
    }

    func testSaveAndFetchTasks() throws {
        let (service, defaults, suite) = makeService()
        defer { defaults.removePersistentDomain(forName: suite) }

        let tasks = [
            StudyTask(title: "Study Swift", subject: "iOS", priority: .high)
        ]

        try service.saveTasks(tasks)
        XCTAssertEqual(try service.fetchTasks(), tasks)
    }

    func testFetchReturnsSamplesWhenNoDataExists() throws {
        let (service, defaults, suite) = makeService()
        defer { defaults.removePersistentDomain(forName: suite) }

        let fetchedTasks = try service.fetchTasks()

        XCTAssertEqual(fetchedTasks.count, 3)
        XCTAssertEqual(fetchedTasks[0].title, "Complete Swift assignment")
        XCTAssertEqual(fetchedTasks[1].title, "Revise machine learning")
        XCTAssertEqual(fetchedTasks[2].title, "Read operating systems notes")
    }

    func testSavedEmptyArrayRemainsEmpty() throws {
        let (service, defaults, suite) = makeService()
        defer { defaults.removePersistentDomain(forName: suite) }

        try service.saveTasks([])
        XCTAssertEqual(try service.fetchTasks(), [])
    }

    func testMultipleTasksPersistence() throws {
        let (service, defaults, suite) = makeService()
        defer { defaults.removePersistentDomain(forName: suite) }

        let tasks = [
            StudyTask(title: "Task One", subject: "Swift"),
            StudyTask(title: "Task Two", subject: "Python")
        ]

        try service.saveTasks(tasks)
        XCTAssertEqual(try service.fetchTasks().count, 2)
    }
}
