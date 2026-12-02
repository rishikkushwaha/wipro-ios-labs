import SwiftUI
import UIKit

@main
struct AssessmentM3App: App {
    var body: some Scene {
        WindowGroup {
            NavigationHost()
                .ignoresSafeArea()
        }
    }
}

struct NavigationHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let navigationController = UINavigationController(
            rootViewController: RegistrationViewController()
        )
        navigationController.navigationBar.prefersLargeTitles = true
        return navigationController
    }

    func updateUIViewController(
        _ uiViewController: UINavigationController,
        context: Context
    ) {}
}
