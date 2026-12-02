import SwiftUI

struct TaskDetailView: View {
    @EnvironmentObject private var viewModel: TaskViewModel
    let taskID: UUID

    private var task: StudyTask? {
        viewModel.task(withID: taskID)
    }

    var body: some View {
        Group {
            if let task {
                Form {
                    Section("Task Information") {
                        LabeledContent("Title", value: task.title)
                        LabeledContent("Subject", value: task.subject)
                        LabeledContent("Priority", value: task.priority.rawValue)
                        LabeledContent("Due Date", value: task.dueDate.formatted(date: .long, time: .omitted))
                        LabeledContent("Status", value: task.isCompleted ? "Completed" : "Pending")
                    }

                    Section("Notes") {
                        Text(task.notes.isEmpty ? "No notes added." : task.notes)
                    }

                    Section {
                        Button {
                            viewModel.toggleCompletion(for: task)
                        } label: {
                            Label(
                                task.isCompleted ? "Mark as Pending" : "Mark as Completed",
                                systemImage: "checkmark.circle"
                            )
                        }

                        Button(role: .destructive) {
                            viewModel.deleteTask(task)
                        } label: {
                            Label("Delete Task", systemImage: "trash")
                        }
                    }
                }
            } else {
                ContentUnavailableView(
                    "Task Unavailable",
                    systemImage: "exclamationmark.circle",
                    description: Text("This task may have been deleted.")
                )
            }
        }
        .navigationTitle("Task Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
