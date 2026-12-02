import SwiftUI
import UIKit

struct TaskGroupDemoView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> TaskGroupViewController {
        TaskGroupViewController()
    }

    func updateUIViewController(
        _ uiViewController: TaskGroupViewController,
        context: Context
    ) {}
}

struct Course {
    let id: Int
    let name: String
}

enum CourseFetchError: Error {
    case simulatedFailure
}

struct CourseResult {
    let courseID: Int
    let course: Course?
    let error: String?
}

final class CourseService {

    static func fetchCourse(id: Int) async throws -> Course {
        print("[Course \(id)] Started")

        try await Task.sleep(for: .seconds(2))
        try Task.checkCancellation()

        if id == 103 {
            throw CourseFetchError.simulatedFailure
        }

        return Course(
            id: id,
            name: "Course \(id)"
        )
    }
}

@MainActor
final class TaskGroupViewController: UIViewController {

    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let runButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    private let indicator = UIActivityIndicatorView(style: .medium)
    private let statusLabel = UILabel()
    private let resultLabel = UILabel()

    private var operationTask: Task<Void, Never>?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        titleLabel.text = "Task Groups"
        titleLabel.font = .boldSystemFont(ofSize: 27)
        titleLabel.textAlignment = .center

        descriptionLabel.text =
            "Compare sequential and concurrent course fetching."
        descriptionLabel.textAlignment = .center
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textColor = .secondaryLabel

        runButton.setTitle("Run Comparison", for: .normal)
        runButton.backgroundColor = .systemBlue
        runButton.setTitleColor(.white, for: .normal)
        runButton.layer.cornerRadius = 10
        runButton.addTarget(
            self,
            action: #selector(runComparison),
            for: .touchUpInside
        )

        cancelButton.setTitle("Cancel", for: .normal)
        cancelButton.backgroundColor = .systemRed
        cancelButton.setTitleColor(.white, for: .normal)
        cancelButton.layer.cornerRadius = 10
        cancelButton.isEnabled = false
        cancelButton.alpha = 0.5
        cancelButton.addTarget(
            self,
            action: #selector(cancelOperation),
            for: .touchUpInside
        )

        statusLabel.text = "Status: Ready"
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0

        resultLabel.text = "Results will appear here."
        resultLabel.numberOfLines = 0
        resultLabel.font = .systemFont(ofSize: 15)

        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            descriptionLabel,
            runButton,
            cancelButton,
            indicator,
            statusLabel,
            resultLabel
        ])

        stack.axis = .vertical
        stack.spacing = 20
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
            runButton.heightAnchor.constraint(equalToConstant: 48),
            cancelButton.heightAnchor.constraint(equalToConstant: 48)
        ])
    }

    @objc private func runComparison() {
        guard operationTask == nil else { return }

        runButton.isEnabled = false
        cancelButton.isEnabled = true
        cancelButton.alpha = 1
        indicator.startAnimating()

        statusLabel.text = "Status: Running..."
        resultLabel.text = "Fetching five courses..."

        operationTask = Task {
            do {
                let ids = [101, 102, 103, 104, 105]

                let sequentialStart = ContinuousClock.now
                let sequentialResults = await fetchSequential(ids: ids)
                let sequentialTime = sequentialStart.duration(
                    to: .now
                )

                try Task.checkCancellation()

                let concurrentStart = ContinuousClock.now
                let concurrentResults = try await fetchConcurrent(ids: ids)
                let concurrentTime = concurrentStart.duration(
                    to: .now
                )

                try Task.checkCancellation()

                statusLabel.text = "Status: Completed"

                resultLabel.text = """
                SEQUENTIAL
                Time: \(sequentialTime)

                CONCURRENT (TASK GROUP)
                Time: \(concurrentTime)

                \(formatResults(concurrentResults))

                Sequential results: \(sequentialResults.count)
                Concurrent results: \(concurrentResults.count)

                One simulated failure: Course 103
                """

                print("[TaskGroup] Comparison completed")

            } catch is CancellationError {
                statusLabel.text = "Status: Cancelled"
                resultLabel.text = "Operation cancelled."

                print("[TaskGroup] Parent task cancelled")

            } catch {
                statusLabel.text = "Status: Failed"
                resultLabel.text = "Unexpected error: \(error)"
            }

            finishOperation()
        }
    }

    private func fetchSequential(ids: [Int]) async -> [CourseResult] {
        var results: [CourseResult] = []

        for id in ids {
            do {
                let course = try await CourseService.fetchCourse(id: id)
                results.append(
                    CourseResult(
                        courseID: id,
                        course: course,
                        error: nil
                    )
                )
            } catch is CancellationError {
                return results
            } catch {
                results.append(
                    CourseResult(
                        courseID: id,
                        course: nil,
                        error: "Failed"
                    )
                )
            }
        }

        return results
    }

    private func fetchConcurrent(
        ids: [Int]
    ) async throws -> [CourseResult] {

        let results = await withTaskGroup(
            of: CourseResult.self
        ) { group in

            for id in ids {
                group.addTask {
                    do {
                        let course = try await CourseService.fetchCourse(
                            id: id
                        )

                        return CourseResult(
                            courseID: id,
                            course: course,
                            error: nil
                        )
                    } catch {
                        return CourseResult(
                            courseID: id,
                            course: nil,
                            error: error is CancellationError
                                ? "Cancelled"
                                : "Failed"
                        )
                    }
                }
            }

            var collectedResults: [CourseResult] = []

            for await result in group {
                collectedResults.append(result)
            }

            return collectedResults.sorted {
                $0.courseID < $1.courseID
            }
        }

        try Task.checkCancellation()
        return results
    }

    private func formatResults(_ results: [CourseResult]) -> String {
        results.map { result in
            if let course = result.course {
                return "✅ \(course.name)"
            } else {
                return "❌ Course \(result.courseID): \(result.error ?? "Error")"
            }
        }.joined(separator: "\n")
    }

    @objc private func cancelOperation() {
        operationTask?.cancel()
        statusLabel.text = "Status: Cancelling..."
    }

    private func finishOperation() {
        indicator.stopAnimating()
        runButton.isEnabled = true
        cancelButton.isEnabled = false
        cancelButton.alpha = 0.5
        operationTask = nil
    }
}
