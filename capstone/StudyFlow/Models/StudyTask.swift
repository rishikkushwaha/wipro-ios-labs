import Foundation

enum TaskPriority: String, Codable, CaseIterable, Identifiable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var id: String { rawValue }
}

struct StudyTask: Identifiable, Codable, Equatable {
    let id: UUID
    var title: String
    var subject: String
    var notes: String
    var dueDate: Date
    var priority: TaskPriority
    var isCompleted: Bool

    init(
        id: UUID = UUID(),
        title: String,
        subject: String,
        notes: String = "",
        dueDate: Date = Date(),
        priority: TaskPriority = .medium,
        isCompleted: Bool = false
    ) {
        self.id = id
        self.title = title
        self.subject = subject
        self.notes = notes
        self.dueDate = dueDate
        self.priority = priority
        self.isCompleted = isCompleted
    }

    static var samples: [StudyTask] {
        [
            StudyTask(
                title: "Complete Swift assignment",
                subject: "iOS Development",
                notes: "Finish the SwiftUI assignment",
                dueDate: Calendar.current.date(byAdding: .day, value: 1, to: Date()) ?? Date(),
                priority: .high
            ),
            StudyTask(
                title: "Revise machine learning",
                subject: "Machine Learning",
                dueDate: Calendar.current.date(byAdding: .day, value: 2, to: Date()) ?? Date(),
                priority: .medium
            ),
            StudyTask(
                title: "Read operating systems notes",
                subject: "Operating Systems",
                dueDate: Calendar.current.date(byAdding: .day, value: 3, to: Date()) ?? Date(),
                priority: .low,
                isCompleted: true
            )
        ]
    }
}
