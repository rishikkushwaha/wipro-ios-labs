import SwiftUI
import UIKit

struct AsyncAwaitDemoView: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> AsyncAwaitViewController {
        AsyncAwaitViewController()
    }

    func updateUIViewController(
        _ uiViewController: AsyncAwaitViewController,
        context: Context
    ) {
    }
}

struct Product {
    let name: String
    let price: Double
}

enum FetchMode: Int {
    case success
    case empty
    case failure
}

enum FetchError: Error {
    case serverFailure
}

final class ProductService {

    static func fetchProducts(mode: FetchMode) async throws -> [Product] {

        print("[Task] Fetch function started")

        // Simulate a network delay without blocking the main thread.
        try await Task.sleep(for: .seconds(4))

        // Stop processing if the task was cancelled.
        try Task.checkCancellation()

        switch mode {
        case .success:
            print("[Task] Products fetched successfully")

            return [
                Product(name: "MacBook Air", price: 999.00),
                Product(name: "iPhone", price: 799.00),
                Product(name: "iPad", price: 499.00)
            ]

        case .empty:
            print("[Task] Empty response received")
            return []

        case .failure:
            print("[Task] Simulated server failure")
            throw FetchError.serverFailure
        }
    }
}

@MainActor
final class AsyncAwaitViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let modeSelector = UISegmentedControl(
        items: ["Success", "Empty", "Failure"]
    )
    private let fetchButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    private let activityIndicator = UIActivityIndicatorView(style: .medium)
    private let statusLabel = UILabel()
    private let resultLabel = UILabel()

    private var fetchTask: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        setupInterface()

        print("[Task] View loaded | Main Thread: \(Thread.isMainThread)")
    }

    private func setupInterface() {

        titleLabel.text = "Async / Await and Task"
        titleLabel.font = .boldSystemFont(ofSize: 25)
        titleLabel.textAlignment = .center

        descriptionLabel.text =
            "Select a response type and fetch products asynchronously."
        descriptionLabel.font = .systemFont(ofSize: 16)
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .secondaryLabel

        modeSelector.selectedSegmentIndex = 0

        fetchButton.setTitle("Fetch Products", for: .normal)
        fetchButton.backgroundColor = .systemBlue
        fetchButton.setTitleColor(.white, for: .normal)
        fetchButton.layer.cornerRadius = 10
        fetchButton.addTarget(
            self,
            action: #selector(startFetching),
            for: .touchUpInside
        )

        cancelButton.setTitle("Cancel Request", for: .normal)
        cancelButton.backgroundColor = .systemRed
        cancelButton.setTitleColor(.white, for: .normal)
        cancelButton.layer.cornerRadius = 10
        cancelButton.isEnabled = false
        cancelButton.alpha = 0.5
        cancelButton.addTarget(
            self,
            action: #selector(cancelFetching),
            for: .touchUpInside
        )

        activityIndicator.hidesWhenStopped = true

        statusLabel.text = "Status: Ready"
        statusLabel.font = .systemFont(ofSize: 16, weight: .medium)
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        resultLabel.text = "Products will appear here."
        resultLabel.font = .systemFont(ofSize: 16)
        resultLabel.textAlignment = .left
        resultLabel.numberOfLines = 0

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel,
            modeSelector,
            fetchButton,
            cancelButton,
            activityIndicator,
            statusLabel,
            resultLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 20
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
            fetchButton.heightAnchor.constraint(equalToConstant: 48),
            cancelButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    @objc private func startFetching() {

        guard fetchTask == nil else {
            return
        }

        let selectedMode = FetchMode(
            rawValue: modeSelector.selectedSegmentIndex
        ) ?? .success

        updateLoadingState()

        print("[Task] Creating a new Task")

        fetchTask = Task {

            do {
                let products = try await ProductService.fetchProducts(
                    mode: selectedMode
                )

                try Task.checkCancellation()

                if products.isEmpty {
                    statusLabel.text = "Status: Empty"
                    resultLabel.text = "No products were found."
                } else {
                    statusLabel.text = "Status: Success"

                    resultLabel.text = products.map {
                        "\($0.name) - $\(String(format: "%.2f", $0.price))"
                    }.joined(separator: "\n")
                }

                print("[Task] UI updated with fetched result")

            } catch is CancellationError {

                statusLabel.text = "Status: Cancelled"
                resultLabel.text = "The request was cancelled."

                print("[Task] Cancellation handled")

            } catch {

                statusLabel.text = "Status: Failure"
                resultLabel.text = "Unable to fetch products. Please try again."

                print("[Task] Error handled: \(error)")
            }

            finishFetching()
        }
    }

    private func updateLoadingState() {

        statusLabel.text = "Status: Loading..."
        resultLabel.text = "Fetching products. Please wait..."

        activityIndicator.startAnimating()

        fetchButton.isEnabled = false
        fetchButton.alpha = 0.5

        cancelButton.isEnabled = true
        cancelButton.alpha = 1.0
        modeSelector.isEnabled = false
    }

    @objc private func cancelFetching() {

        guard let task = fetchTask else {
            return
        }

        print("[Task] Cancellation requested")
        task.cancel()
    }

    private func finishFetching() {

        activityIndicator.stopAnimating()

        fetchButton.isEnabled = true
        fetchButton.alpha = 1.0

        cancelButton.isEnabled = false
        cancelButton.alpha = 0.5

        modeSelector.isEnabled = true

        fetchTask = nil
    }
}
