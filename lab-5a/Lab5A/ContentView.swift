import SwiftUI
import UIKit

struct GCDDemoView: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> GCDDemoViewController {
        return GCDDemoViewController()
    }

    func updateUIViewController(
        _ uiViewController: GCDDemoViewController,
        context: Context
    ) {
    }
}

final class GCDDemoViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let submitButton = UIButton(type: .system)
    private let activityIndicator = UIActivityIndicatorView(style: .medium)
    private let statusLabel = UILabel()
    private let resultLabel = UILabel()

    private var isProcessing = false

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        setupInterface()
        logExecution("View loaded")
    }

    private func setupInterface() {

        titleLabel.text = "Grand Central Dispatch"
        titleLabel.font = .boldSystemFont(ofSize: 25)
        titleLabel.textAlignment = .center

        descriptionLabel.text =
            "Tap the button to simulate a slow background operation."
        descriptionLabel.font = .systemFont(ofSize: 16)
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .secondaryLabel

        submitButton.setTitle("Start Operation", for: .normal)
        submitButton.titleLabel?.font = .boldSystemFont(ofSize: 18)
        submitButton.backgroundColor = .systemBlue
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.layer.cornerRadius = 10
        submitButton.addTarget(
            self,
            action: #selector(startOperation),
            for: .touchUpInside
        )

        activityIndicator.hidesWhenStopped = true

        statusLabel.text = "Status: Ready"
        statusLabel.font = .systemFont(ofSize: 16)
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        resultLabel.text = "Result will appear here."
        resultLabel.font = .systemFont(ofSize: 17, weight: .medium)
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel,
            submitButton,
            activityIndicator,
            statusLabel,
            resultLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 24
        stackView.alignment = .fill
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 25
            ),
            stackView.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -25
            ),
            stackView.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            ),
            submitButton.heightAnchor.constraint(equalToConstant: 52)
        ])
    }

    @objc private func startOperation() {

        guard !isProcessing else {
            return
        }

        isProcessing = true

        submitButton.isEnabled = false
        submitButton.alpha = 0.5

        statusLabel.text = "Status: Processing..."
        resultLabel.text = "Please wait..."
        activityIndicator.startAnimating()

        logExecution("Button tapped on main thread")

        DispatchQueue.global(qos: .userInitiated).async {

            self.logExecution("Background operation started")

            // Simulate a delayed response without blocking a thread.
            DispatchQueue.global(qos: .userInitiated).asyncAfter(
                deadline: .now() + 4
            ) {

                self.logExecution("Background operation completed")

                let result = "Operation completed successfully!"

                // UI updates must execute on the main thread.
                DispatchQueue.main.async {

                    self.logExecution("Updating UI on main thread")

                    self.statusLabel.text = "Status: Completed"
                    self.resultLabel.text = result

                    self.activityIndicator.stopAnimating()

                    self.submitButton.isEnabled = true
                    self.submitButton.alpha = 1.0

                    self.isProcessing = false
                }
            }
        }
    }

    private func logExecution(_ message: String) {

        let thread = Thread.isMainThread
            ? "Main Thread"
            : "Background Thread"

        print("[GCD] \(message) | \(thread)")
    }
}
