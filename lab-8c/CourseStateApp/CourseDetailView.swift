import SwiftUI

struct CourseDetailView: View {

    let course: Course

    @EnvironmentObject private var courseStore: CourseStore

    @State private var showDescription = true

    private var isFavorite: Bool {
        courseStore.isFavorite(course)
    }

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
                .frame(height: 200)

                HStack {
                    Text(course.category.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.blue)

                    Spacer()

                    FavoriteButton(isFavorite: isFavorite) {
                        courseStore.toggleFavorite(course)
                    }
                }

                Text(course.title)
                    .font(.largeTitle.weight(.bold))

                Label(
                    course.instructor,
                    systemImage: "person"
                )
                .foregroundStyle(.secondary)

                Label(
                    course.duration,
                    systemImage: "clock"
                )
                .foregroundStyle(.secondary)

                Divider()

                Button {
                    showDescription.toggle()
                } label: {
                    HStack {
                        Text("About this course")
                            .font(.title2.weight(.bold))

                        Spacer()

                        Image(
                            systemName: showDescription
                                ? "chevron.up"
                                : "chevron.down"
                        )
                    }
                }
                .buttonStyle(.plain)

                if showDescription {
                    Text(course.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                        .lineSpacing(5)
                        .transition(.opacity)
                }
            }
            .padding()
        }
        .animation(.easeInOut, value: showDescription)
        .navigationTitle("Course Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
