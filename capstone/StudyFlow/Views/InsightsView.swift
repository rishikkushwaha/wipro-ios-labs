import SwiftUI

struct InsightsView: View {
    @EnvironmentObject private var viewModel: TaskViewModel

    private var insights: TaskInsights {
        TaskInsights(tasks: viewModel.tasks)
    }

    var body: some View {
        List {
            Section("Overall Progress") {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Completion Rate")
                        Spacer()
                        Text("\(insights.completionPercentage, specifier: "%.1f")%")
                            .fontWeight(.bold)
                    }

                    ProgressView(value: insights.completionPercentage, total: 100)
                }
                .padding(.vertical, 8)
            }

            Section("Task Summary") {
                LabeledContent("Total Tasks", value: "\(insights.totalTasks)")
                LabeledContent("Completed Tasks", value: "\(insights.completedTasks)")
                LabeledContent("Pending Tasks", value: "\(insights.pendingTasks)")
                LabeledContent("Overdue Tasks", value: "\(insights.overdueTasks)")
                LabeledContent("High Priority Pending", value: "\(insights.highPriorityPendingTasks)")
            }

            Section {
                if insights.totalTasks == 0 {
                    ContentUnavailableView(
                        "No Insights Yet",
                        systemImage: "chart.bar",
                        description: Text("Add study tasks to see your progress.")
                    )
                } else {
                    Text("Keep working consistently. Every completed task brings you closer to your goals.")
                        .foregroundStyle(.secondary)
                }
            }
        }
        .navigationTitle("Insights")
    }
}
