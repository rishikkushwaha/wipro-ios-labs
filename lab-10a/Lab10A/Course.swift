import Foundation

struct Course: Identifiable, Equatable {
    let id: Int
    let name: String
    let instructor: String

    static let samples = [
        Course(id: 1, name: "Swift Programming", instructor: "Alex"),
        Course(id: 2, name: "SwiftUI Development", instructor: "Sam"),
        Course(id: 3, name: "iOS Testing", instructor: "Jordan")
    ]
}
