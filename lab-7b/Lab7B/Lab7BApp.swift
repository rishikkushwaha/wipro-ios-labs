import SwiftUI
import UIKit

@main
struct Lab7BApp: App {
    var body: some Scene {
        WindowGroup {
            CourseNavigationHost()
                .ignoresSafeArea()
        }
    }
}

struct CourseNavigationHost: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> UINavigationController {
        let listController = CourseListViewController()
        let navigationController = UINavigationController(
            rootViewController: listController
        )

        return navigationController
    }

    func updateUIViewController(
        _ uiViewController: UINavigationController,
        context: Context
    ) {}
}
