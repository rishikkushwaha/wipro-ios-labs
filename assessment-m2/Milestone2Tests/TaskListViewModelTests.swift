import XCTest
@testable import Milestone2

@MainActor
final class TaskListViewModelTests: XCTestCase {

    func testAddTask() {
        let viewModel = TaskListViewModel()
        viewModel.newTaskTitle = "Learn Swift"

        viewModel.addTask()

        XCTAssertEqual(viewModel.tasks.count, 1)
        XCTAssertEqual(viewModel.tasks.first?.title, "Learn Swift")
        XCTAssertEqual(viewModel.newTaskTitle, "")
    }

    func testEmptyTaskIsNotAdded() {
        let viewModel = TaskListViewModel()
        viewModel.newTaskTitle = "   "

        viewModel.addTask()

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func testToggleTaskCompletion() {
        let viewModel = TaskListViewModel()
        viewModel.newTaskTitle = "Practice UIKit"
        viewModel.addTask()

        let taskID = viewModel.tasks[0].id
        viewModel.toggleTask(id: taskID)

        XCTAssertTrue(viewModel.tasks[0].isCompleted)
    }

    func testDeleteTask() {
        let viewModel = TaskListViewModel()
        viewModel.newTaskTitle = "Delete me"
        viewModel.addTask()

        let taskID = viewModel.tasks[0].id
        viewModel.deleteTask(id: taskID)

        XCTAssertTrue(viewModel.tasks.isEmpty)
    }

    func testPendingAndCompletedFilters() {
        let viewModel = TaskListViewModel()

        viewModel.newTaskTitle = "Task One"
        viewModel.addTask()

        viewModel.newTaskTitle = "Task Two"
        viewModel.addTask()

        let firstID = viewModel.tasks[0].id
        viewModel.toggleTask(id: firstID)

        viewModel.selectedFilter = .completed
        XCTAssertEqual(viewModel.filteredTasks.count, 1)

        viewModel.selectedFilter = .pending
        XCTAssertEqual(viewModel.filteredTasks.count, 1)
    }
}
