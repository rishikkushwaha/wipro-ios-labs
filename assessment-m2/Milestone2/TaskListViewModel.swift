import Foundation

enum DashboardState: Equatable {
    case idle
    case loading
    case success(String)
    case failure(String)
    case cancelled
}

@MainActor
final class TaskListViewModel: ObservableObject {

    @Published private(set) var tasks: [TaskItem] = []

    @Published var newTaskTitle = ""

    @Published var selectedFilter: TaskFilter = .all

    @Published private(set) var dashboardState: DashboardState = .idle

    @Published var simulateError = false

    private var dashboardTask: Task<Void, Never>?

    var filteredTasks: [TaskItem] {
        switch selectedFilter {
        case .all:
            return tasks

        case .pending:
            return tasks.filter { !$0.isCompleted }

        case .completed:
            return tasks.filter { $0.isCompleted }
        }
    }

    func addTask() {
        let title = newTaskTitle.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !title.isEmpty else {
            return
        }

        tasks.append(
            TaskItem(title: title)
        )

        newTaskTitle = ""
    }

    func toggleTask(id: UUID) {
        guard let index = tasks.firstIndex(
            where: { $0.id == id }
        ) else {
            return
        }

        tasks[index].isCompleted.toggle()
    }

    func deleteTask(id: UUID) {
        tasks.removeAll { $0.id == id }
    }

    func fetchDashboard() {
        guard dashboardTask == nil else {
            return
        }

        dashboardState = .loading

        let shouldFail = simulateError

        dashboardTask = Task {
            do {
                let dashboard = try await DashboardService.fetchDashboard(
                    shouldFail: shouldFail
                )

                try Task.checkCancellation()

                let summary = """
                COURSES
                \(dashboard.courses.joined(separator: "\n"))

                ANNOUNCEMENTS
                \(dashboard.announcements.joined(separator: "\n"))
                """

                dashboardState = .success(summary)

            } catch is CancellationError {
                dashboardState = .cancelled

            } catch {
                dashboardState = .failure(
                    error.localizedDescription
                )
            }

            dashboardTask = nil
        }
    }

    func cancelDashboardFetch() {
        dashboardTask?.cancel()
    }
}
