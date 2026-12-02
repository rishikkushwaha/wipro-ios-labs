import UIKit

final class RegistrationViewController: UIViewController {

    private let nameField = UITextField()
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let registerButton = UIButton(type: .system)
    private let messageLabel = UILabel()
    private let formStack = UIStackView()

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Registration"
        view.backgroundColor = .systemBackground

        setupUI()
        setupConstraints()

        let tapGesture = UITapGestureRecognizer(
            target: self,
            action: #selector(dismissKeyboard)
        )
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }

    private func setupUI() {
        nameField.placeholder = "Full Name"
        emailField.placeholder = "Email Address"
        passwordField.placeholder = "Password"

        passwordField.isSecureTextEntry = true
        emailField.keyboardType = .emailAddress
        emailField.autocapitalizationType = .none

        [nameField, emailField, passwordField].forEach {
            $0.borderStyle = .roundedRect
            $0.heightAnchor.constraint(equalToConstant: 50).isActive = true
            $0.autocorrectionType = .no
        }

        registerButton.setTitle("Register & Browse Posts", for: .normal)
        registerButton.backgroundColor = .systemBlue
        registerButton.tintColor = .white
        registerButton.layer.cornerRadius = 10
        registerButton.titleLabel?.font = .boldSystemFont(ofSize: 17)
        registerButton.heightAnchor.constraint(equalToConstant: 52).isActive = true
        registerButton.addTarget(
            self,
            action: #selector(registerTapped),
            for: .touchUpInside
        )

        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.textColor = .systemRed

        formStack.axis = .vertical
        formStack.spacing = 18
        formStack.translatesAutoresizingMaskIntoConstraints = false

        [nameField, emailField, passwordField, registerButton, messageLabel]
            .forEach { formStack.addArrangedSubview($0) }

        view.addSubview(formStack)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            formStack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 24
            ),
            formStack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -24
            ),
            formStack.centerYAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.centerYAnchor
            )
        ])
    }

    @objc private func registerTapped() {
        dismissKeyboard()

        let name = nameField.text?.trimmingCharacters(
            in: .whitespacesAndNewlines
        ) ?? ""

        let email = emailField.text?.trimmingCharacters(
            in: .whitespacesAndNewlines
        ) ?? ""

        let password = passwordField.text ?? ""

        guard !name.isEmpty else {
            showError("Please enter your name.")
            return
        }

        guard isValidEmail(email) else {
            showError("Please enter a valid email address.")
            return
        }

        guard password.count >= 6 else {
            showError("Password must contain at least 6 characters.")
            return
        }

        let postsVC = PostsViewController()
        navigationController?.pushViewController(postsVC, animated: true)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        return email.range(
            of: pattern,
            options: .regularExpression
        ) != nil
    }

    private func showError(_ message: String) {
        messageLabel.textColor = .systemRed
        messageLabel.text = message
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}
