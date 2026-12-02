import Foundation
import Combine

final class CourseStore: ObservableObject {

    @Published var courses: [Course] = Course.sampleCourses
    @Published private(set) var favoriteIDs: Set<Int> = []

    var favoriteCourses: [Course] {
        courses.filter { favoriteIDs.contains($0.id) }
    }

    func isFavorite(_ course: Course) -> Bool {
        favoriteIDs.contains(course.id)
    }

    func toggleFavorite(_ course: Course) {
        if favoriteIDs.contains(course.id) {
            favoriteIDs.remove(course.id)
        } else {
            favoriteIDs.insert(course.id)
        }
    }

    func removeFavorite(_ course: Course) {
        favoriteIDs.remove(course.id)
    }
}
