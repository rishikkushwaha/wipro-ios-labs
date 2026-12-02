import XCTest
@testable import StudyFlow

@MainActor
final class TaskViewModelTests: XCTestCase {
    func testLoadsTasks() {
        let service = FakeTaskService(tasks: StudyTask.samples)
        let viewModel = TaskViewModel(service: service)

        XCTAssertEqual(viewModel.tasks.count, 3)
    }

    func testAddsValidTask() {
        let service = FakeTaskService()
        let viewModel = TaskViewModel(service: service)

        let result = viewModel.addTask(
            title: "Study Swift",
            subject: "iOS",
            notes: "Practice SwiftUI",
            dueDate: Date(),
            priority: .high
        )

        XCTAssertTrue(result)
        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Study Swift")
    }

    func testRejectsInvalidTask() {
        let service = FakeTaskService()
        let viewModel = TaskViewModel(service: service)

        let result = viewModel.addTask(
            title: "AB",
            subject: "iOS",
            notes: "",
            dueDate: Date(),
            priority: .medium
        )

        XCTAssertFalse(result)
        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
    }

    func testTogglesCompletion() {
        let task = StudyTask(title: "Study Swift", subject: "iOS")
        let service = FakeTaskService(tasks: [task])
        let viewModel = TaskViewModel(service: service)

        viewModel.toggleCompletion(for: task)

        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }

    func testDeletesTask() {
        let task = StudyTask(title: "Study Swift", subject: "iOS")
        let service = FakeTaskService(tasks: [task])
        let viewModel = TaskViewModel(service: service)

        viewModel.deleteTask(task)

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func testFindsTaskByID() {
        let task = StudyTask(title: "Study Swift", subject: "iOS")
        let service = FakeTaskService(tasks: [task])
        let viewModel = TaskViewModel(service: service)

        XCTAssertEqual(viewModel.task(withID: task.id), task)
    }

    func testFailedSaveDoesNotUpdateTasks() {
        let service = FakeTaskService()
        service.shouldFailSave = true
        let viewModel = TaskViewModel(service: service)

        let result = viewModel.addTask(
            title: "Study Swift",
            subject: "iOS",
            notes: "",
            dueDate: Date(),
            priority: .medium
        )

        XCTAssertFalse(result)
        XCTAssertTrue(viewModel.tasks.isEmpty)
        XCTAssertNotNil(viewModel.errorMessage)
    }
}

private final class FakeTaskService: TaskServiceProtocol {
    var tasks: [StudyTask]
    var shouldFailSave = false

    init(tasks: [StudyTask] = []) {
        self.tasks = tasks
    }

    func fetchTasks() throws -> [StudyTask] {
        tasks
    }

    func saveTasks(_ tasks: [StudyTask]) throws {
        if shouldFailSave {
            throw TaskServiceError.encodingFailed
        }
        self.tasks = tasks
    }
}
