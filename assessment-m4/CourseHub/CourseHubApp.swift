import SwiftUI

@main
struct CourseHubApp: App {

    @StateObject private var courseStore = CourseStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(courseStore)
        }
    }
}
