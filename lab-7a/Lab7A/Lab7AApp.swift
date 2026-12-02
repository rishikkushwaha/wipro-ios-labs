import SwiftUI

@main
struct Lab7AApp: App {
    var body: some Scene {
        WindowGroup {
            ProfileFormHost()
                .ignoresSafeArea()
        }
    }
}

struct ProfileFormHost: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> ProfileViewController {
        ProfileViewController()
    }

    func updateUIViewController(
        _ uiViewController: ProfileViewController,
        context: Context
    ) {}
}
