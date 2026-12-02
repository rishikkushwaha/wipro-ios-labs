import Foundation

struct Course: Identifiable {
    let id: Int
    let title: String
    let instructor: String
    let category: String
    let duration: String
    let level: String
    let description: String
    let icon: String

    static let sampleCourses: [Course] = [
        Course(
            id: 1,
            title: "Swift Programming",
            instructor: "Apple Development",
            category: "iOS Development",
            duration: "6 Weeks",
            level: "Beginner",
            description: "Learn Swift fundamentals, variables, functions, structures, classes and protocols. Build a strong foundation for developing iOS applications.",
            icon: "swift"
        ),
        Course(
            id: 2,
            title: "SwiftUI Fundamentals",
            instructor: "Mobile Development",
            category: "iOS Development",
            duration: "4 Weeks",
            level: "Intermediate",
            description: "Learn declarative UI development using SwiftUI. Explore views, modifiers, stacks, navigation and state management.",
            icon: "rectangle.3.group"
        ),
        Course(
            id: 3,
            title: "Python Programming",
            instructor: "Computer Science",
            category: "Programming",
            duration: "8 Weeks",
            level: "Beginner",
            description: "Explore Python syntax, data structures, functions, object-oriented programming and practical problem solving.",
            icon: "chevron.left.forwardslash.chevron.right"
        ),
        Course(
            id: 4,
            title: "Machine Learning",
            instructor: "AI Academy",
            category: "Artificial Intelligence",
            duration: "10 Weeks",
            level: "Advanced",
            description: "Understand supervised learning, unsupervised learning, model evaluation and practical machine learning workflows.",
            icon: "brain.head.profile"
        ),
        Course(
            id: 5,
            title: "Data Science",
            instructor: "Data Academy",
            category: "Data Science",
            duration: "8 Weeks",
            level: "Intermediate",
            description: "Learn data analysis, visualization, statistics and working with real-world datasets.",
            icon: "chart.bar.xaxis"
        )
    ]
}
