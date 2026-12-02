import UIKit

final class MainViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentStack = UIStackView()

    private let nameField = UITextField()
    private let notificationSwitch = UISwitch()
    private let levelControl = UISegmentedControl(items: [
        "Beginner", "Intermediate", "Advanced"
    ])
    private let progressSlider = UISlider()

    private let summaryLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        print("MainViewController: viewDidLoad")

        title = "UI Controls Lab"
        view.backgroundColor = .systemBackground

        setupScrollView()
        setupControls()
        updateSummary()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("MainViewController: viewWillAppear")

        // Refresh data when returning to this screen.
        updateSummary()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("MainViewController: viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("MainViewController: viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("MainViewController: viewDidDisappear")
    }

    private func setupScrollView() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStack.translatesAutoresizingMaskIntoConstraints = false

        contentStack.axis = .vertical
        contentStack.spacing = 20

        view.addSubview(scrollView)
        scrollView.addSubview(contentStack)

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.keyboardLayoutGuide.topAnchor),

            contentStack.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor, constant: 24),
            contentStack.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor, constant: 20),
            contentStack.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor, constant: -20),
            contentStack.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor, constant: -24),
            contentStack.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor, constant: -40)
        ])

        let tap = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)

        scrollView.keyboardDismissMode = .interactive
    }

    private func setupControls() {
        addLabel("Profile Settings", size: 24, bold: true)

        addLabel("Your name")
        nameField.placeholder = "Enter your name"
        nameField.borderStyle = .roundedRect
        nameField.autocorrectionType = .no
        nameField.addTarget(
            self,
            action: #selector(controlChanged),
            for: .editingChanged
        )
        contentStack.addArrangedSubview(nameField)

        addLabel("Notifications")
        notificationSwitch.isOn = true
        notificationSwitch.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )
        contentStack.addArrangedSubview(notificationSwitch)

        addLabel("Experience level")
        levelControl.selectedSegmentIndex = 0
        levelControl.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )
        contentStack.addArrangedSubview(levelControl)

        addLabel("Course progress")
        progressSlider.minimumValue = 0
        progressSlider.maximumValue = 100
        progressSlider.value = 50
        progressSlider.addTarget(
            self,
            action: #selector(controlChanged),
            for: .valueChanged
        )
        contentStack.addArrangedSubview(progressSlider)

        addLabel("Live Summary", size: 20, bold: true)

        summaryLabel.numberOfLines = 0
        summaryLabel.font = .systemFont(ofSize: 16)
        summaryLabel.backgroundColor = .secondarySystemBackground
        summaryLabel.layer.cornerRadius = 12
        summaryLabel.layer.masksToBounds = true
        summaryLabel.textAlignment = .left

        let summaryContainer = UIView()
        summaryContainer.addSubview(summaryLabel)
        summaryLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            summaryLabel.topAnchor.constraint(equalTo: summaryContainer.topAnchor, constant: 14),
            summaryLabel.bottomAnchor.constraint(equalTo: summaryContainer.bottomAnchor, constant: -14),
            summaryLabel.leadingAnchor.constraint(equalTo: summaryContainer.leadingAnchor, constant: 14),
            summaryLabel.trailingAnchor.constraint(equalTo: summaryContainer.trailingAnchor, constant: -14)
        ])

        contentStack.addArrangedSubview(summaryContainer)

        let nextButton = UIButton(type: .system)
        nextButton.setTitle("Open Lifecycle Screen", for: .normal)
        nextButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        nextButton.backgroundColor = .systemBlue
        nextButton.setTitleColor(.white, for: .normal)
        nextButton.layer.cornerRadius = 10
        nextButton.heightAnchor.constraint(equalToConstant: 50).isActive = true
        nextButton.addTarget(
            self,
            action: #selector(openLifecycleScreen),
            for: .touchUpInside
        )

        contentStack.addArrangedSubview(nextButton)
    }

    private func addLabel(
        _ text: String,
        size: CGFloat = 16,
        bold: Bool = false
    ) {
        let label = UILabel()
        label.text = text
        label.font = bold
            ? .boldSystemFont(ofSize: size)
            : .systemFont(ofSize: size)

        contentStack.addArrangedSubview(label)
    }

    @objc private func controlChanged() {
        updateSummary()
    }

    private func updateSummary() {
        let name = nameField.text?.isEmpty == false
            ? nameField.text!
            : "Not provided"

        let notificationStatus = notificationSwitch.isOn
            ? "Enabled"
            : "Disabled"

        let selectedLevel = levelControl.titleForSegment(
            at: levelControl.selectedSegmentIndex
        ) ?? "Not selected"

        let progress = Int(progressSlider.value)

        summaryLabel.text = """
        Name: \(name)

        Notifications: \(notificationStatus)

        Experience: \(selectedLevel)

        Course Progress: \(progress)%
        """
    }

    @objc private func openLifecycleScreen() {
        view.endEditing(true)

        let details = LifecycleDetailsViewController()
        navigationController?.pushViewController(
            details,
            animated: true
        )
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}

final class LifecycleDetailsViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        print("DetailsViewController: viewDidLoad")

        title = "Lifecycle Details"
        view.backgroundColor = .systemBackground

        let label = UILabel()
        label.text = """
        Second Screen

        Check the Xcode console for lifecycle logs.

        Tap Back to return to the controls screen.
        """
        label.numberOfLines = 0
        label.textAlignment = .center
        label.font = .systemFont(ofSize: 18)

        view.addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            label.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24)
        ])
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        print("DetailsViewController: viewWillAppear")
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        print("DetailsViewController: viewDidAppear")
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        print("DetailsViewController: viewWillDisappear")
    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        print("DetailsViewController: viewDidDisappear")
    }
}
