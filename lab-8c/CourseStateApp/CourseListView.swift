import SwiftUI

struct CourseListView: View {

    @EnvironmentObject private var courseStore: CourseStore

    @State private var searchText = ""
    @State private var showFavoritesOnly = false

    private var filteredCourses: [Course] {
        var result = showFavoritesOnly
            ? courseStore.favoriteCourses
            : courseStore.courses

        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.category.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result
    }

    var body: some View {
        NavigationStack {
            Group {
                if filteredCourses.isEmpty {
                    emptyState
                } else {
                    courseList
                }
            }
            .navigationTitle("Course Explorer")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showFavoritesOnly.toggle()
                    } label: {
                        Label(
                            showFavoritesOnly ? "All Courses" : "Favourites",
                            systemImage: showFavoritesOnly
                                ? "book"
                                : "heart.fill"
                        )
                    }
                }
            }
        }
    }

    private var courseList: some View {
        List {
            Section {
                ForEach(filteredCourses) { course in
                    NavigationLink(value: course) {
                        CourseRowView(
                            course: course,
                            isFavorite: favoriteBinding(for: course)
                        )
                    }
                }
            } header: {
                HStack {
                    Text(showFavoritesOnly ? "Favourite Courses" : "All Courses")

                    Spacer()

                    Text("\(filteredCourses.count) courses")
                }
            }
        }
        .listStyle(.insetGrouped)
        .searchable(
            text: $searchText,
            prompt: "Search courses"
        )
        .navigationDestination(for: Course.self) { course in
            CourseDetailView(course: course)
                .environmentObject(courseStore)
        }
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "heart.slash")
                .font(.system(size: 55))
                .foregroundStyle(.secondary)

            Text(
                showFavoritesOnly
                    ? "No Favourites Yet"
                    : "No Courses Found"
            )
            .font(.title2.weight(.bold))

            Text(
                showFavoritesOnly
                    ? "Add courses to your favourites using the heart button."
                    : "Try another search term."
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .multilineTextAlignment(.center)

            if showFavoritesOnly {
                Button("Browse All Courses") {
                    showFavoritesOnly = false
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func favoriteBinding(for course: Course) -> Binding<Bool> {
        Binding(
            get: {
                courseStore.isFavorite(course)
            },
            set: { newValue in
                if newValue != courseStore.isFavorite(course) {
                    courseStore.toggleFavorite(course)
                }
            }
        )
    }
}

#Preview {
    CourseListView()
        .environmentObject(CourseStore())
}
