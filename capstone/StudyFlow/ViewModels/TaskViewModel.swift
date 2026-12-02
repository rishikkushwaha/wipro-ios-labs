import Foundation
import Combine

@MainActor
final class TaskViewModel: ObservableObject {
    @Published private(set) var tasks: [StudyTask] = []
    @Published var errorMessage: String?

    private let service: TaskServiceProtocol

    init(service: TaskServiceProtocol = TaskService()) {
        self.service = service
        loadTasks()
    }

    func loadTasks() {
        do {
            tasks = try service.fetchTasks()
        } catch {
            errorMessage = "Unable to load tasks: \(error.localizedDescription)"
        }
    }

    func addTask(
        title: String,
        subject: String,
        notes: String,
        dueDate: Date,
        priority: TaskPriority
    ) -> Bool {
        switch TaskValidator.validate(title: title, subject: subject) {
        case .failure(let error):
            errorMessage = error.localizedDescription
            return false

        case .success:
            let task = StudyTask(
                title: title.trimmingCharacters(in: .whitespacesAndNewlines),
                subject: subject.trimmingCharacters(in: .whitespacesAndNewlines),
                notes: notes,
                dueDate: dueDate,
                priority: priority
            )

            return updateTasks(tasks + [task])
        }
    }

    func toggleCompletion(for task: StudyTask) {
        var updated = tasks

        guard let index = updated.firstIndex(where: { $0.id == task.id }) else {
            return
        }

        updated[index].isCompleted.toggle()
        _ = updateTasks(updated)
    }

    func deleteTask(_ task: StudyTask) {
        let updated = tasks.filter { $0.id != task.id }
        _ = updateTasks(updated)
    }

    func task(withID id: UUID) -> StudyTask? {
        tasks.first { $0.id == id }
    }

    private func updateTasks(_ updated: [StudyTask]) -> Bool {
        do {
            try service.saveTasks(updated)
            tasks = updated
            errorMessage = nil
            return true
        } catch {
            errorMessage = "Unable to save tasks: \(error.localizedDescription)"
            return false
        }
    }
}
