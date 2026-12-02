import SwiftUI

struct ContentView: View {

    @EnvironmentObject private var store: CourseStore

    @State private var searchText = ""
    @State private var showFavoritesOnly = false

    private var displayedCourses: [Course] {
        var result = showFavoritesOnly
            ? store.favoriteCourses
            : store.courses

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
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Welcome to CourseHub")
                            .font(.title2.bold())

                        Text("Explore courses and save your favourites.")
                            .foregroundStyle(.secondary)

                        HStack {
                            Label(
                                "\(store.courses.count) Courses",
                                systemImage: "book"
                            )

                            Spacer()

                            Label(
                                "\(store.favoriteIDs.count) Favourites",
                                systemImage: "heart.fill"
                            )
                            .foregroundStyle(.pink)
                        }
                        .font(.caption)
                    }
                    .padding(.vertical, 8)
                }

                Section {
                    Toggle("Show favourites only", isOn: $showFavoritesOnly)
                }

                Section("Available Courses") {
                    if displayedCourses.isEmpty {
                        ContentUnavailableView(
                            "No Courses Found",
                            systemImage: "book.closed",
                            description: Text("Try another search or change the favourites filter.")
                        )
                    } else {
                        ForEach(displayedCourses) { course in
                            NavigationLink(value: course) {
                                CourseRowView(
                                    course: course,
                                    isFavorite: favoriteBinding(for: course)
                                )
                            }
                        }
                    }
                }
            }
            .navigationTitle("CourseHub")
            .searchable(text: $searchText, prompt: "Search courses")
            .navigationDestination(for: Course.self) { course in
                CourseDetailView(course: course)
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        RegistrationView()
                    } label: {
                        Image(systemName: "person.crop.circle.badge.plus")
                    }
                    .accessibilityLabel("Register for a course")
                }
            }
        }
    }

    private func favoriteBinding(for course: Course) -> Binding<Bool> {
        Binding(
            get: {
                store.isFavorite(course)
            },
            set: { newValue in
                store.setFavorite(newValue, for: course)
            }
        )
    }
}
