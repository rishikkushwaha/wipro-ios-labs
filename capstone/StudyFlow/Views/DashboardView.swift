import SwiftUI

struct DashboardView: View {
    @EnvironmentObject private var viewModel: TaskViewModel

    private var insights: TaskInsights {
        TaskInsights(tasks: viewModel.tasks)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Welcome to StudyFlow")
                        .font(.largeTitle.bold())

                    Text("Organize your learning, one task at a time.")
                        .foregroundStyle(.secondary)
                }

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                    StatCardView(title: "Total Tasks", value: "\(insights.totalTasks)", symbol: "list.bullet")
                    StatCardView(title: "Completed", value: "\(insights.completedTasks)", symbol: "checkmark.circle")
                    StatCardView(title: "Pending", value: "\(insights.pendingTasks)", symbol: "clock")
                    StatCardView(title: "Overdue", value: "\(insights.overdueTasks)", symbol: "exclamationmark.circle")
                }

                HStack {
                    Text("Recent Tasks")
                        .font(.title2.bold())
                    Spacer()
                }

                if viewModel.tasks.isEmpty {
                    ContentUnavailableView(
                        "No Tasks Yet",
                        systemImage: "book.closed",
                        description: Text("Add a task to start planning your studies.")
                    )
                } else {
                    ForEach(viewModel.tasks.prefix(5)) { task in
                        NavigationLink {
                            TaskDetailView(taskID: task.id)
                        } label: {
                            TaskRowView(task: task)
                        }
                        .buttonStyle(.plain)

                        Divider()
                    }
                }

                NavigationLink {
                    AddTaskView()
                } label: {
                    Label("Add New Task", systemImage: "plus.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.horizontal).padding(.top).padding(.bottom, 110)
                        .background(Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .padding(.horizontal).padding(.top).padding(.bottom, 110)
        }
        .navigationTitle("Dashboard")
        .alert("StudyFlow", isPresented: errorPresented) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private var errorPresented: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )
    }
}
