import Foundation

struct Course: Identifiable, Hashable {
    let id: Int
    let title: String
    let category: String
    let instructor: String
    let description: String
    let duration: String
    let icon: String

    static let sampleCourses: [Course] = [
        Course(
            id: 1,
            title: "Swift Programming",
            category: "iOS Development",
            instructor: "Apple Development",
            description: "Learn Swift fundamentals, variables, functions, structures, classes and protocols.",
            duration: "6 Weeks",
            icon: "swift"
        ),
        Course(
            id: 2,
            title: "SwiftUI Development",
            category: "iOS Development",
            instructor: "Mobile Academy",
            description: "Learn declarative interface development, views, modifiers and navigation using SwiftUI.",
            duration: "5 Weeks",
            icon: "rectangle.3.group"
        ),
        Course(
            id: 3,
            title: "Python Programming",
            category: "Programming",
            instructor: "Code Academy",
            description: "Explore Python syntax, data structures, functions and object-oriented programming.",
            duration: "8 Weeks",
            icon: "chevron.left.forwardslash.chevron.right"
        ),
        Course(
            id: 4,
            title: "Machine Learning",
            category: "Artificial Intelligence",
            instructor: "AI Academy",
            description: "Understand machine learning algorithms, model training and evaluation.",
            duration: "10 Weeks",
            icon: "brain.head.profile"
        )
    ]
}
