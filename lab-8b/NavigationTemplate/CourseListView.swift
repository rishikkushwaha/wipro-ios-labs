import SwiftUI

struct CourseListView: View {

    @State private var navigationPath: [Course] = []

    var body: some View {
        NavigationStack(path: $navigationPath) {
            List(Course.sampleCourses) { course in
                NavigationLink(value: course) {
                    CourseRowView(course: course)
                }
            }
            .navigationTitle("My Courses")
            .navigationDestination(for: Course.self) { course in
                CourseDetailView(course: course)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        navigationPath.removeAll()
                    } label: {
                        Label("Home", systemImage: "house")
                    }
                    .accessibilityLabel("Go to Home")
                }
            }
        }
    }
}

struct CourseRowView: View {
    let course: Course

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: course.icon)
                .font(.system(size: 28))
                .foregroundStyle(.blue)
                .frame(width: 48, height: 48)
                .background(Color.blue.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                    .font(.headline)

                Text(course.category)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 7)
        .contentShape(Rectangle())
    }
}

#Preview {
    CourseListView()
}
