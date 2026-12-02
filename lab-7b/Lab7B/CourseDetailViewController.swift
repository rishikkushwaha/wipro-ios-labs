import UIKit

final class CourseDetailViewController: UIViewController {

    private let course: Course

    private let titleLabel = UILabel()
    private let instructorLabel = UILabel()
    private let durationLabel = UILabel()
    private let descriptionLabel = UILabel()

    init(course: Course) {
        self.course = course
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        return nil
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Course Details"
        view.backgroundColor = .systemBackground

        setupInterface()
        displayCourse()
    }

    private func setupInterface() {

        titleLabel.font = .boldSystemFont(ofSize: 27)
        titleLabel.numberOfLines = 0

        instructorLabel.font = .systemFont(ofSize: 17)
        instructorLabel.textColor = .secondaryLabel

        durationLabel.font = .systemFont(ofSize: 16)
        durationLabel.textColor = .secondaryLabel

        descriptionLabel.font = .systemFont(ofSize: 17)
        descriptionLabel.numberOfLines = 0

        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            instructorLabel,
            durationLabel,
            descriptionLabel
        ])

        stackView.axis = .vertical
        stackView.spacing = 22
        stackView.alignment = .fill
        stackView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 35
            ),
            stackView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 25
            ),
            stackView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -25
            )
        ])
    }

    private func displayCourse() {
        titleLabel.text = course.title
        instructorLabel.text = "Instructor: \(course.instructor)"
        durationLabel.text = "Duration: \(course.duration)"
        descriptionLabel.text = course.description
    }
}
