import SwiftUI
import UIKit

@main
struct Lab7CApp: App {
    var body: some Scene {
        WindowGroup {
            UIKitAppHost()
                .ignoresSafeArea()
        }
    }
}

struct UIKitAppHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let root = MainViewController()
        let navigationController = UINavigationController(rootViewController: root)
        return navigationController
    }

    func updateUIViewController(
        _ uiViewController: UINavigationController,
        context: Context
    ) {}
}
