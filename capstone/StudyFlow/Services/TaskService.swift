import Foundation

protocol TaskServiceProtocol {
    func fetchTasks() throws -> [StudyTask]
    func saveTasks(_ tasks: [StudyTask]) throws
}

enum TaskServiceError: Error {
    case encodingFailed
}

final class TaskService: TaskServiceProtocol {
    private let defaults: UserDefaults
    private let storageKey: String

    init(
        defaults: UserDefaults = .standard,
        storageKey: String = "studyflow.tasks"
    ) {
        self.defaults = defaults
        self.storageKey = storageKey
    }

    func fetchTasks() throws -> [StudyTask] {
        guard let data = defaults.data(forKey: storageKey) else {
            return StudyTask.samples
        }

        return try JSONDecoder().decode([StudyTask].self, from: data)
    }

    func saveTasks(_ tasks: [StudyTask]) throws {
        let data = try JSONEncoder().encode(tasks)
        defaults.set(data, forKey: storageKey)
    }
}
