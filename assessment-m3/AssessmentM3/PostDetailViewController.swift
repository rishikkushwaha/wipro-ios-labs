import UIKit

final class PostDetailViewController: UIViewController {

    private let post: Post

    private let titleLabel = UILabel()
    private let bodyLabel = UILabel()
    private let userLabel = UILabel()

    init(post: Post) {
        self.post = post
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Post Details"
        view.backgroundColor = .systemBackground

        setupUI()
        setupConstraints()
        displayPost()
    }

    private func setupUI() {
        [titleLabel, bodyLabel, userLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            $0.numberOfLines = 0
        }

        titleLabel.font = .boldSystemFont(ofSize: 23)
        bodyLabel.font = .systemFont(ofSize: 17)
        bodyLabel.textColor = .secondaryLabel
        userLabel.font = .systemFont(ofSize: 14)
        userLabel.textColor = .secondaryLabel

        view.addSubview(titleLabel)
        view.addSubview(bodyLabel)
        view.addSubview(userLabel)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 30
            ),
            titleLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 24
            ),
            titleLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -24
            ),

            bodyLabel.topAnchor.constraint(
                equalTo: titleLabel.bottomAnchor,
                constant: 20
            ),
            bodyLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            bodyLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            userLabel.topAnchor.constraint(
                equalTo: bodyLabel.bottomAnchor,
                constant: 25
            ),
            userLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            userLabel.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor)
        ])
    }

    private func displayPost() {
        titleLabel.text = post.title.capitalized
        bodyLabel.text = post.body
        userLabel.text = "Post ID: \(post.id) | User ID: \(post.userId)"
    }
}
