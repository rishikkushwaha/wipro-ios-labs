import Foundation

struct Course: Identifiable, Hashable {
    let id: String
    let title: String
    let category: String
    let instructor: String
    let duration: String
    let description: String
    let icon: String

    static let samples: [Course] = [
        Course(
            id: "swift",
            title: "Swift Programming",
            category: "iOS Development",
            instructor: "Apple Developer",
            duration: "6 weeks",
            description: "Learn Swift fundamentals, optionals, functions, closures, protocols and object-oriented programming.",
            icon: "swift"
        ),
        Course(
            id: "swiftui",
            title: "SwiftUI Development",
            category: "iOS Development",
            instructor: "CourseHub Team",
            duration: "8 weeks",
            description: "Build modern iOS interfaces using declarative views, state management and navigation.",
            icon: "rectangle.3.group"
        ),
        Course(
            id: "python",
            title: "Python Programming",
            category: "Programming",
            instructor: "CourseHub Team",
            duration: "5 weeks",
            description: "Understand Python syntax, collections, functions, modules and practical programming.",
            icon: "chevron.left.forwardslash.chevron.right"
        ),
        Course(
            id: "ml",
            title: "Machine Learning",
            category: "Artificial Intelligence",
            instructor: "CourseHub Team",
            duration: "10 weeks",
            description: "Explore supervised learning, model evaluation, feature engineering and machine learning workflows.",
            icon: "brain.head.profile"
        ),
        Course(
            id: "uiux",
            title: "UI/UX Design",
            category: "Design",
            instructor: "CourseHub Team",
            duration: "4 weeks",
            description: "Learn design principles, user experience, wireframing and interface design.",
            icon: "paintpalette"
        )
    ]
}
