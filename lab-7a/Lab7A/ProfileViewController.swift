import UIKit

final class ProfileViewController: UIViewController,
                                  UITextFieldDelegate,
                                  UIPickerViewDataSource,
                                  UIPickerViewDelegate {

    private let courses = [
        "iOS Development",
        "Android Development",
        "Web Development",
        "Data Science",
        "Artificial Intelligence",
        "Machine Learning"
    ]

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let stackView = UIStackView()

    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let courseField = UITextField()

    private let submitButton = UIButton(type: .system)
    private let errorLabel = UILabel()

    private let coursePicker = UIPickerView()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        setupInterface()
        setupCoursePicker()
        setupKeyboardHandling()
    }

    private func setupInterface() {

        titleLabel.text = "Create Your Profile"
        titleLabel.font = .boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center
        titleLabel.accessibilityIdentifier = "profileTitle"

        subtitleLabel.text = "Enter your details below."
        subtitleLabel.font = .systemFont(ofSize: 16)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.textAlignment = .center

        configureTextField(
            nameField,
            placeholder: "Full Name",
            keyboard: .default,
            contentType: .name,
            identifier: "nameField"
        )

        configureTextField(
            emailField,
            placeholder: "Email Address",
            keyboard: .emailAddress,
            contentType: .emailAddress,
            identifier: "emailField"
        )

        emailField.autocapitalizationType = .none
        emailField.autocorrectionType = .no

        configureTextField(
            courseField,
            placeholder: "Select Course",
            keyboard: .default,
            contentType: nil,
            identifier: "courseField"
        )

        courseField.inputView = coursePicker

        let toolbar = UIToolbar()
        toolbar.sizeToFit()

        let doneButton = UIBarButtonItem(
            title: "Done",
            style: .done,
            target: self,
            action: #selector(dismissKeyboard)
        )

        toolbar.items = [
            UIBarButtonItem(
                barButtonSystemItem: .flexibleSpace,
                target: nil,
                action: nil
            ),
            doneButton
        ]

        courseField.inputAccessoryView = toolbar

        submitButton.setTitle("Submit Profile", for: .normal)
        submitButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        submitButton.backgroundColor = .systemBlue
        submitButton.setTitleColor(.white, for: .normal)
        submitButton.layer.cornerRadius = 10
        submitButton.accessibilityLabel = "Submit profile"
        submitButton.accessibilityIdentifier = "submitButton"
        submitButton.heightAnchor.constraint(
            equalToConstant: 52
        ).isActive = true

        submitButton.addTarget(
            self,
            action: #selector(submitProfile),
            for: .touchUpInside
        )

        errorLabel.textColor = .systemRed
        errorLabel.font = .systemFont(ofSize: 14)
        errorLabel.numberOfLines = 0
        errorLabel.textAlignment = .center
        errorLabel.isHidden = true
        errorLabel.accessibilityIdentifier = "errorLabel"

        stackView.axis = .vertical
        stackView.spacing = 18
        stackView.alignment = .fill
        stackView.translatesAutoresizingMaskIntoConstraints = false

        [
            titleLabel,
            subtitleLabel,
            nameField,
            emailField,
            courseField,
            errorLabel,
            submitButton
        ].forEach {
            stackView.addArrangedSubview($0)
        }

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        scrollView.keyboardDismissMode = .interactive

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(stackView)

        NSLayoutConstraint.activate([

            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.leadingAnchor.constraint(
                equalTo: view.leadingAnchor
            ),
            scrollView.trailingAnchor.constraint(
                equalTo: view.trailingAnchor
            ),
            scrollView.bottomAnchor.constraint(
                equalTo: view.bottomAnchor
            ),

            contentView.topAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.topAnchor
            ),
            contentView.leadingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.leadingAnchor
            ),
            contentView.trailingAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.trailingAnchor
            ),
            contentView.bottomAnchor.constraint(
                equalTo: scrollView.contentLayoutGuide.bottomAnchor
            ),

            contentView.widthAnchor.constraint(
                equalTo: scrollView.frameLayoutGuide.widthAnchor
            ),

            stackView.topAnchor.constraint(
                equalTo: contentView.topAnchor,
                constant: 55
            ),
            stackView.leadingAnchor.constraint(
                equalTo: contentView.leadingAnchor,
                constant: 25
            ),
            stackView.trailingAnchor.constraint(
                equalTo: contentView.trailingAnchor,
                constant: -25
            ),
            stackView.bottomAnchor.constraint(
                equalTo: contentView.bottomAnchor,
                constant: -35
            )
        ])
    }

    private func configureTextField(
        _ field: UITextField,
        placeholder: String,
        keyboard: UIKeyboardType,
        contentType: UITextContentType?,
        identifier: String
    ) {

        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.font = .systemFont(ofSize: 16)
        field.keyboardType = keyboard
        field.textContentType = contentType
        field.autocorrectionType = .no
        field.clearButtonMode = .whileEditing
        field.delegate = self
        field.accessibilityLabel = placeholder
        field.accessibilityIdentifier = identifier

        field.heightAnchor.constraint(
            equalToConstant: 50
        ).isActive = true
    }

    private func setupCoursePicker() {

        coursePicker.dataSource = self
        coursePicker.delegate = self

        coursePicker.accessibilityLabel = "Course selection"
    }

    private func setupKeyboardHandling() {

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )

        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }

    func numberOfComponents(
        in pickerView: UIPickerView
    ) -> Int {
        1
    }

    func pickerView(
        _ pickerView: UIPickerView,
        numberOfRowsInComponent component: Int
    ) -> Int {
        courses.count
    }

    func pickerView(
        _ pickerView: UIPickerView,
        titleForRow row: Int,
        forComponent component: Int
    ) -> String? {
        courses[row]
    }

    func pickerView(
        _ pickerView: UIPickerView,
        didSelectRow row: Int,
        inComponent component: Int
    ) {
        courseField.text = courses[row]
        errorLabel.isHidden = true
    }

    func textFieldShouldReturn(
        _ textField: UITextField
    ) -> Bool {

        if textField == nameField {
            emailField.becomeFirstResponder()
        } else if textField == emailField {
            courseField.becomeFirstResponder()
        } else {
            dismissKeyboard()
        }

        return true
    }

    @objc private func submitProfile() {

        dismissKeyboard()

        let name = nameField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let email = emailField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        let course = courseField.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        guard !name.isEmpty else {
            showError("Please enter your full name.")
            nameField.becomeFirstResponder()
            return
        }

        guard !email.isEmpty else {
            showError("Please enter your email address.")
            emailField.becomeFirstResponder()
            return
        }

        guard isValidEmail(email) else {
            showError("Please enter a valid email address.")
            emailField.becomeFirstResponder()
            return
        }

        guard !course.isEmpty else {
            showError("Please select a course.")
            courseField.becomeFirstResponder()
            return
        }

        errorLabel.isHidden = true

        let alert = UIAlertController(
            title: "Profile Submitted",
            message: """
            Name: \(name)
            Email: \(email)
            Course: \(course)
            """,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "OK", style: .default)
        )

        present(alert, animated: true)
    }

    private func isValidEmail(_ email: String) -> Bool {

        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        return email.range(
            of: pattern,
            options: .regularExpression
        ) != nil
    }

    private func showError(_ message: String) {

        errorLabel.text = message
        errorLabel.isHidden = false
    }
}
