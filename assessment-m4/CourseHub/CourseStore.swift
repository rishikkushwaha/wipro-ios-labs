import Foundation

final class CourseStore: ObservableObject {

    @Published var courses: [Course] = Course.samples

    @Published private(set) var favoriteIDs: Set<String> = []

    func isFavorite(_ course: Course) -> Bool {
        favoriteIDs.contains(course.id)
    }

    func setFavorite(_ isFavorite: Bool, for course: Course) {
        if isFavorite {
            favoriteIDs.insert(course.id)
        } else {
            favoriteIDs.remove(course.id)
        }
    }

    func toggleFavorite(_ course: Course) {
        setFavorite(!isFavorite(course), for: course)
    }

    var favoriteCourses: [Course] {
        courses.filter { favoriteIDs.contains($0.id) }
    }
}
