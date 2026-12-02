import SwiftUI

struct CourseCardView: View {
    let course: Course

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.blue.opacity(0.12))

                Image(systemName: course.icon)
                    .font(.system(size: 28, weight: .semibold))
                    .foregroundStyle(.blue)
            }
            .frame(width: 65, height: 65)

            VStack(alignment: .leading, spacing: 7) {
                Text(course.title)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(course.category)
                    .font(.caption)
                    .foregroundStyle(.blue)

                HStack(spacing: 12) {
                    Label(course.duration, systemImage: "clock")
                    Label(course.level, systemImage: "chart.bar")
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 8)
        .contentShape(Rectangle())
    }
}

#Preview {
    CourseCardView(course: Course.sampleCourses[0])
        .padding()
}
