import Foundation

struct TaskInsights {
    let tasks: [StudyTask]
    let referenceDate: Date

    init(tasks: [StudyTask], referenceDate: Date = Date()) {
        self.tasks = tasks
        self.referenceDate = referenceDate
    }

    var totalTasks: Int {
        tasks.count
    }

    var completedTasks: Int {
        tasks.filter(\.isCompleted).count
    }

    var pendingTasks: Int {
        totalTasks - completedTasks
    }

    var overdueTasks: Int {
        tasks.filter {
            !$0.isCompleted &&
            Calendar.current.startOfDay(for: $0.dueDate) <
            Calendar.current.startOfDay(for: referenceDate)
        }.count
    }

    var completionPercentage: Double {
        guard totalTasks > 0 else { return 0 }
        return Double(completedTasks) / Double(totalTasks) * 100
    }

    var highPriorityPendingTasks: Int {
        tasks.filter {
            !$0.isCompleted && $0.priority == .high
        }.count
    }
}
