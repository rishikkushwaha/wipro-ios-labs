import SwiftUI

@main
struct Lab5BApp: App {
    var body: some Scene {
        WindowGroup {
            AsyncAwaitDemoView()
                .ignoresSafeArea()
        }
    }
}
