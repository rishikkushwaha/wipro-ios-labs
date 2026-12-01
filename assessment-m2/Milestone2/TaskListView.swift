import SwiftUI

struct TaskListView: View {

    @StateObject private var viewModel = TaskListViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {

                taskInput

                Picker(
                    "Filter",
                    selection: $viewModel.selectedFilter
                ) {
                    Text("All").tag(TaskFilter.all)
                    Text("Pending").tag(TaskFilter.pending)
                    Text("Completed").tag(TaskFilter.completed)
                }
                .pickerStyle(.segmented)

                taskList

                Divider()

                dashboardSection
            }
            .padding()
            .navigationTitle("MVVM Task Manager")
        }
    }

    private var taskInput: some View {
        HStack {
            TextField(
                "Enter a task",
                text: $viewModel.newTaskTitle
            )
            .textFieldStyle(.roundedBorder)

            Button("Add") {
                viewModel.addTask()
            }
            .buttonStyle(.borderedProminent)
        }
    }

    private var taskList: some View {
        List {
            ForEach(viewModel.filteredTasks) { task in
                HStack {
                    Button {
                        viewModel.toggleTask(id: task.id)
                    } label: {
                        Image(
                            systemName: task.isCompleted
                                ? "checkmark.circle.fill"
                                : "circle"
                        )
                    }
                    .buttonStyle(.plain)

                    Text(task.title)
                        .strikethrough(task.isCompleted)

                    Spacer()

                    Button(role: .destructive) {
                        viewModel.deleteTask(id: task.id)
                    } label: {
                        Image(systemName: "trash")
                    }
                }
            }
        }
        .listStyle(.plain)
        .frame(minHeight: 160)
    }

    private var dashboardSection: some View {
        VStack(spacing: 12) {

            Text("Concurrent Dashboard Fetch")
                .font(.headline)

            Toggle(
                "Simulate server error",
                isOn: $viewModel.simulateError
            )

            HStack {
                Button("Fetch Data") {
                    viewModel.fetchDashboard()
                }
                .buttonStyle(.borderedProminent)

                Button("Cancel") {
                    viewModel.cancelDashboardFetch()
                }
                .buttonStyle(.bordered)
            }

            dashboardStatus
                .frame(maxWidth: .infinity)
        }
        .padding(.vertical, 8)
    }

    @ViewBuilder
    private var dashboardStatus: some View {
        switch viewModel.dashboardState {

        case .idle:
            Text("Status: Ready")

        case .loading:
            ProgressView("Fetching both data sources...")

        case .success(let result):
            Text(result)
                .font(.system(size: 13))
                .frame(maxWidth: .infinity, alignment: .leading)

        case .failure(let message):
            Text("Error: \(message)")
                .foregroundStyle(.red)

        case .cancelled:
            Text("Request cancelled.")
                .foregroundStyle(.orange)
        }
    }
}
