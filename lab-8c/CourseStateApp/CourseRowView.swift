import SwiftUI

struct CourseRowView: View {

    let course: Course
    @Binding var isFavorite: Bool

    var body: some View {
        HStack(spacing: 14) {

            Image(systemName: course.icon)
                .font(.system(size: 27))
                .foregroundStyle(.blue)
                .frame(width: 55, height: 55)
                .background(Color.blue.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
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

            FavoriteButton(isFavorite: isFavorite) {
                isFavorite.toggle()
            }
        }
        .padding(.vertical, 7)
        .contentShape(Rectangle())
    }
}
