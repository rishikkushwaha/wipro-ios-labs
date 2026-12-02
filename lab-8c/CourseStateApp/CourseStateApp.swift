import SwiftUI

@main
struct CourseStateApp: App {

    @StateObject private var courseStore = CourseStore()

    var body: some Scene {
        WindowGroup {
            CourseListView()
                .environmentObject(courseStore)
        }
    }
}
