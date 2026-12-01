import SwiftUI

@main
struct Lab5DApp: App {
    var body: some Scene {
        WindowGroup {
            ConcurrencySafetyView()
                .ignoresSafeArea()
        }
    }
}
