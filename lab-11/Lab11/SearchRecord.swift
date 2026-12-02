import Foundation

struct SearchRecord: Identifiable {
    let id: Int
    let title: String
    let category: String

    static func generate(count: Int = 8000) -> [SearchRecord] {
        let categories = [
            "Swift",
            "SwiftUI",
            "UIKit",
            "Networking",
            "Testing",
            "Performance",
            "Development",
            "Programming"
        ]

        return (0..<count).map { index in
            let category = categories[index % categories.count]

            return SearchRecord(
                id: index,
                title: "\(category) Course \(index)",
                category: category
            )
        }
    }
}
