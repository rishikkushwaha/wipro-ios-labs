import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject private var viewModel: TaskViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var subject = ""
    @State private var notes = ""
    @State private var dueDate = Date()
    @State private var priority: TaskPriority = .medium

    var body: some View {
        Form {
            Section("Task Information") {
                TextField("Task title", text: $title)
                    .accessibilityIdentifier("taskTitleField")

                TextField("Subject", text: $subject)
                    .accessibilityIdentifier("taskSubjectField")

                TextField("Notes (optional)", text: $notes, axis: .vertical)
                    .lineLimit(3...5)
            }

            Section("Schedule") {
                DatePicker("Due Date", selection: $dueDate, displayedComponents: .date)

                Picker("Priority", selection: $priority) {
                    ForEach(TaskPriority.allCases) { item in
                        Text(item.rawValue).tag(item)
                    }
                }
            }

            Section {
                Button("Save Task") {
                    saveTask()
                }
                .frame(maxWidth: .infinity)
                .accessibilityIdentifier("saveTaskButton")
            }
        }
        .navigationTitle("New Task")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
        .alert("Unable to Save", isPresented: errorPresented) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private func saveTask() {
        let saved = viewModel.addTask(
            title: title,
            subject: subject,
            notes: notes,
            dueDate: dueDate,
            priority: priority
        )

        if saved {
            dismiss()
        }
    }

    private var errorPresented: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )
    }
}
