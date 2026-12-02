import SwiftUI

struct CourseDetailView: View {

    let course: Course

    @EnvironmentObject private var store: CourseStore

    private var favoriteBinding: Binding<Bool> {
        Binding(
            get: {
                store.isFavorite(course)
            },
            set: { newValue in
                store.setFavorite(newValue, for: course)
            }
        )
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Image(systemName: course.icon)
                    .font(.system(size: 65))
                    .foregroundStyle(.blue)
                    .frame(maxWidth: .infinity)
                    .frame(height: 180)
                    .background(.blue.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                VStack(alignment: .leading, spacing: 8) {
                    Text(course.title)
                        .font(.largeTitle.bold())

                    Text(course.category)
                        .font(.headline)
                        .foregroundStyle(.blue)
                }

                Divider()

                Label(course.instructor, systemImage: "person")
                Label(course.duration, systemImage: "clock")

                VStack(alignment: .leading, spacing: 8) {
                    Text("About this course")
                        .font(.title3.bold())

                    Text(course.description)
                        .foregroundStyle(.secondary)
                }

                Toggle(isOn: favoriteBinding) {
                    Label(
                        "Add to favourites",
                        systemImage: "heart.fill"
                    )
                }
                .tint(.pink)

                Text("Your favourite selection is shared with the course list.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
