import SwiftUI
import UIKit

// Intentionally unsafe: shared mutable state without synchronization.
final class UnsafeCounter: @unchecked Sendable {
    // Deliberately unprotected to demonstrate a data race.
    var value = 0
}

// Safe shared mutable state protected by actor isolation.
actor SafeCounter {
    private var value = 0

    func increment(by amount: Int) {
        value += amount
    }

    func getValue() -> Int {
        value
    }
}

struct ConcurrencySafetyView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> ConcurrencySafetyViewController {
        ConcurrencySafetyViewController()
    }

    func updateUIViewController(
        _ uiViewController: ConcurrencySafetyViewController,
        context: Context
    ) {}
}

@MainActor
final class ConcurrencySafetyViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let runButton = UIButton(type: .system)
    private let indicator = UIActivityIndicatorView(style: .medium)
    private let statusLabel = UILabel()
    private let unsafeResultLabel = UILabel()
    private let safeResultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        titleLabel.text = "Concurrency Safety"
        titleLabel.font = .boldSystemFont(ofSize: 26)
        titleLabel.textAlignment = .center

        descriptionLabel.text =
            "Compare an unsafe shared counter with an actor-protected counter."
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .secondaryLabel

        runButton.setTitle("Run Counter Test", for: .normal)
        runButton.backgroundColor = .systemBlue
        runButton.setTitleColor(.white, for: .normal)
        runButton.layer.cornerRadius = 10
        runButton.addTarget(
            self,
            action: #selector(runTest),
            for: .touchUpInside
        )

        statusLabel.text = "Status: Ready"
        statusLabel.textAlignment = .center

        unsafeResultLabel.text = "Unsafe counter: Not tested"
        unsafeResultLabel.numberOfLines = 0

        safeResultLabel.text = "Actor counter: Not tested"
        safeResultLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel,
            runButton,
            indicator,
            statusLabel,
            unsafeResultLabel,
            safeResultLabel
        ])

        stack.axis = .vertical
        stack.spacing = 22
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 24
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -24
            ),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            runButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc private func runTest() {
        runButton.isEnabled = false
        indicator.startAnimating()
        statusLabel.text = "Status: Running tests..."

        unsafeResultLabel.text = "Unsafe counter: Running..."
        safeResultLabel.text = "Actor counter: Running..."

        Task {
            let iterations = 10_000
            let workerCount = 100
            let incrementsPerWorker = iterations / workerCount

            // R1: Intentionally unsafe concurrent mutation.
            let unsafeCounter = UnsafeCounter()

            let unsafeValue = await Task.detached {
                DispatchQueue.concurrentPerform(
                    iterations: iterations
                ) { _ in
                    unsafeCounter.value += 1
                }

                return unsafeCounter.value
            }.value

            // R2: Actor protects its internal mutable state.
            let safeCounter = SafeCounter()

            await withTaskGroup(of: Void.self) { group in
                for _ in 0..<workerCount {
                    group.addTask {
                        await safeCounter.increment(
                            by: incrementsPerWorker
                        )
                    }
                }
            }

            let safeValue = await safeCounter.getValue()

            unsafeResultLabel.text = """
            Unsafe counter:
            \(unsafeValue) / \(iterations)
            Expected value: \(iterations)
            """

            safeResultLabel.text = """
            Actor counter:
            \(safeValue) / \(iterations)
            Expected value: \(iterations)
            """

            statusLabel.text = "Status: Completed"

            indicator.stopAnimating()
            runButton.isEnabled = true

            print("[Concurrency] Unsafe result: \(unsafeValue)")
            print("[Concurrency] Actor result: \(safeValue)")
            print("[Concurrency] Expected: \(iterations)")
        }
    }
}
