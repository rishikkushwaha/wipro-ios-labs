import UIKit

final class CourseListViewController: UIViewController,
                                      UITableViewDataSource,
                                      UITableViewDelegate {

    private let courses = Course.sampleCourses
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Courses"
        view.backgroundColor = .systemBackground

        setupTableView()
    }

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "CourseCell"
        )
        tableView.accessibilityLabel = "Course list"

        view.addSubview(tableView)

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            tableView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            tableView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            tableView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            )
        ])
    }

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        courses.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "CourseCell",
            for: indexPath
        )

        let course = courses[indexPath.row]

        var configuration = cell.defaultContentConfiguration()
        configuration.text = course.title
        configuration.secondaryText =
            "\(course.instructor) • \(course.duration)"
        configuration.image = UIImage(systemName: "book.closed")

        cell.contentConfiguration = configuration
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let selectedCourse = courses[indexPath.row]

        let detailController = CourseDetailViewController(
            course: selectedCourse
        )

        navigationController?.pushViewController(
            detailController,
            animated: true
        )
    }
}
