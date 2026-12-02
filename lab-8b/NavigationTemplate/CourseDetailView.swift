import SwiftUI

struct CourseDetailView: View {

    let course: Course

    @State private var isBookmarked = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {

                ZStack {
                    RoundedRectangle(cornerRadius: 22)
                        .fill(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    Image(systemName: course.icon)
                        .font(.system(size: 75))
                        .foregroundStyle(.white)
                }
                .frame(height: 210)

                Text(course.category.uppercased())
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.blue)

                Text(course.title)
                    .font(.largeTitle.weight(.bold))

                Group {
                    Label(
                        "Instructor: \(course.instructor)",
                        systemImage: "person"
                    )

                    Label(
                        "Duration: \(course.duration)",
                        systemImage: "clock"
                    )
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)

                Divider()

                Text("About this course")
                    .font(.title2.weight(.bold))

                Text(course.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .lineSpacing(5)
            }
            .padding()
        }
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isBookmarked.toggle()
                } label: {
                    Image(
                        systemName: isBookmarked
                            ? "bookmark.fill"
                            : "bookmark"
                    )
                }
                .accessibilityLabel(
                    isBookmarked ? "Remove bookmark" : "Bookmark course"
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        CourseDetailView(course: Course.sampleCourses[0])
    }
}
