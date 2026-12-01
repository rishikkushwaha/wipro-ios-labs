import SwiftUI

@main
struct Lab4BApp: App {

    @UIApplicationDelegateAdaptor(AppDelegate.self)
    var appDelegate

    @Environment(\.scenePhase) private var scenePhase

    init() {
        print("APP: Application initialized")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .onChange(of: scenePhase) { oldPhase, newPhase in
                    print("SCENE: \(oldPhase) -> \(newPhase)")

                    switch newPhase {
                    case .active:
                        print("SCENE: Application became active")
                    case .inactive:
                        print("SCENE: Application became inactive")
                    case .background:
                        print("SCENE: Application entered background")
                    @unknown default:
                        print("SCENE: Unknown state")
                    }
                }
        }
    }
}

// MARK: - APP DELEGATE

class AppDelegate: NSObject, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions:
        [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        print("APP: Did finish launching")
        return true
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        print("APP: Did become active")
    }

    func applicationWillResignActive(_ application: UIApplication) {
        print("APP: Will resign active")
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        print("APP: Did enter background")
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        print("APP: Will enter foreground")
    }
}
