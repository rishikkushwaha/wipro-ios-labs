import Foundation

struct Course {
    let id: Int
    let title: String
    let instructor: String
    let duration: String
    let description: String

    static let sampleCourses = [
        Course(
            id: 1,
            title: "Swift Programming",
            instructor: "Apple Developer",
            duration: "4 Weeks",
            description: "Learn Swift fundamentals, data types, functions, closures and object-oriented programming."
        ),
        Course(
            id: 2,
            title: "UIKit Development",
            instructor: "iOS Training Team",
            duration: "6 Weeks",
            description: "Learn UIKit, UIViewController, Auto Layout, navigation and interface development."
        ),
        Course(
            id: 3,
            title: "SwiftUI Development",
            instructor: "iOS Training Team",
            duration: "5 Weeks",
            description: "Build modern iOS interfaces using SwiftUI views, state management and navigation."
        ),
        Course(
            id: 4,
            title: "Concurrency in Swift",
            instructor: "iOS Training Team",
            duration: "3 Weeks",
            description: "Understand GCD, async/await, Tasks, task groups and actor-based concurrency."
        ),
        Course(
            id: 5,
            title: "Networking in iOS",
            instructor: "iOS Training Team",
            duration: "4 Weeks",
            description: "Work with URLSession, REST APIs, Codable and JSON decoding."
        )
    ]
}
