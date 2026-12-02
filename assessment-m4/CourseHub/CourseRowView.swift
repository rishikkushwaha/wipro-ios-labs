import SwiftUI

struct CourseRowView: View {

    let course: Course

    @Binding var isFavorite: Bool

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: course.icon)
                .font(.title2)
                .foregroundStyle(.blue)
                .frame(width: 48, height: 48)
                .background(.blue.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {
                Text(course.title)
                    .font(.headline)

                Text(course.category)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(course.duration)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button {
                isFavorite.toggle()
            } label: {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .font(.title3)
                    .foregroundStyle(isFavorite ? .pink : .secondary)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(
                isFavorite ? "Remove favourite" : "Add favourite"
            )
        }
        .padding(.vertical, 5)
    }
}
