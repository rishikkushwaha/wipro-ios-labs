import XCTest
@testable import StudyFlow

final class TaskInsightsTests: XCTestCase {
    private let referenceDate = Date(timeIntervalSince1970: 1_800_000_000)

    func testTotalTasks() {
        let insights = TaskInsights(tasks: StudyTask.samples, referenceDate: referenceDate)
        XCTAssertEqual(insights.totalTasks, 3)
    }

    func testCompletedTasks() {
        let insights = TaskInsights(tasks: StudyTask.samples, referenceDate: referenceDate)
        XCTAssertEqual(insights.completedTasks, 1)
    }

    func testPendingTasks() {
        let insights = TaskInsights(tasks: StudyTask.samples, referenceDate: referenceDate)
        XCTAssertEqual(insights.pendingTasks, 2)
    }

    func testCompletionPercentage() {
        let insights = TaskInsights(tasks: StudyTask.samples, referenceDate: referenceDate)
        XCTAssertEqual(insights.completionPercentage, 100.0 / 3.0, accuracy: 0.001)
    }

    func testEmptyTaskList() {
        let insights = TaskInsights(tasks: [], referenceDate: referenceDate)
        XCTAssertEqual(insights.totalTasks, 0)
        XCTAssertEqual(insights.completionPercentage, 0)
    }

    func testHighPriorityPendingTasks() {
        let tasks = [
            StudyTask(title: "Task one", subject: "Swift", priority: .high),
            StudyTask(title: "Task two", subject: "Swift", priority: .high, isCompleted: true),
            StudyTask(title: "Task three", subject: "Swift", priority: .low)
        ]

        let insights = TaskInsights(tasks: tasks, referenceDate: referenceDate)
        XCTAssertEqual(insights.highPriorityPendingTasks, 1)
    }
}
