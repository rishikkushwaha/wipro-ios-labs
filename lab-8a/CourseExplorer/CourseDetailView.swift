import SwiftUI

struct CourseDetailView: View {
    let course: Course

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(
                            LinearGradient(
                                colors: [.blue.opacity(0.8), .purple.opacity(0.7)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    Image(systemName: course.icon)
                        .font(.system(size: 75))
                        .foregroundStyle(.white)
                }
                .frame(height: 210)

                VStack(alignment: .leading, spacing: 12) {
                    CategoryLabelView(category: course.category)

                    Text(course.title)
                        .font(.largeTitle.weight(.bold))

                    Text("Instructor: \(course.instructor)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Divider()

                    Text("About this course")
                        .font(.title2.weight(.bold))

                    Text(course.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(5)

                    Divider()

                    HStack {
                        DetailInformationView(
                            title: "Duration",
                            value: course.duration,
                            icon: "clock"
                        )

                        Spacer()

                        DetailInformationView(
                            title: "Level",
                            value: course.level,
                            icon: "chart.bar"
                        )
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailInformationView: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(value)
                .font(.headline)
        }
    }
}

#Preview {
    NavigationStack {
        CourseDetailView(course: Course.sampleCourses[0])
    }
}
