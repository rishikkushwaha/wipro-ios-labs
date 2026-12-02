import UIKit

final class PostsViewController: UIViewController {

    private let tableView = UITableView()
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let statusLabel = UILabel()
    private let retryButton = UIButton(type: .system)

    private let postService = PostService()
    private var posts: [Post] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Posts"
        view.backgroundColor = .systemBackground

        setupUI()
        setupConstraints()
        fetchPosts()
    }

    private func setupUI() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: "PostCell"
        )
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 90

        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.hidesWhenStopped = true

        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        statusLabel.textAlignment = .center
        statusLabel.numberOfLines = 0
        statusLabel.textColor = .secondaryLabel

        retryButton.translatesAutoresizingMaskIntoConstraints = false
        retryButton.setTitle("Retry", for: .normal)
        retryButton.addTarget(
            self,
            action: #selector(retryTapped),
            for: .touchUpInside
        )
        retryButton.isHidden = true

        view.addSubview(tableView)
        view.addSubview(activityIndicator)
        view.addSubview(statusLabel)
        view.addSubview(retryButton)
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            statusLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 25
            ),
            statusLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -25
            ),

            retryButton.topAnchor.constraint(
                equalTo: statusLabel.bottomAnchor,
                constant: 15
            ),
            retryButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }

    private func fetchPosts() {
        activityIndicator.startAnimating()
        tableView.isHidden = true
        statusLabel.isHidden = true
        retryButton.isHidden = true

        postService.fetchPosts { [weak self] result in
            DispatchQueue.main.async {
                guard let self else { return }

                self.activityIndicator.stopAnimating()

                switch result {
                case .success(let fetchedPosts):
                    self.posts = fetchedPosts

                    if fetchedPosts.isEmpty {
                        self.showEmptyState()
                    } else {
                        self.statusLabel.isHidden = true
                        self.retryButton.isHidden = true
                        self.tableView.isHidden = false
                        self.tableView.reloadData()
                    }

                case .failure(let error):
                    self.showErrorState(error.localizedDescription)
                }
            }
        }
    }

    private func showEmptyState() {
        tableView.isHidden = true
        statusLabel.isHidden = false
        retryButton.isHidden = true
        statusLabel.text = "No posts available."
    }

    private func showErrorState(_ message: String) {
        tableView.isHidden = true
        statusLabel.isHidden = false
        retryButton.isHidden = false
        statusLabel.text = "Unable to load posts.\n\(message)"
    }

    @objc private func retryTapped() {
        fetchPosts()
    }
}

extension PostsViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        posts.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "PostCell",
            for: indexPath
        )

        let post = posts[indexPath.row]

        var configuration = cell.defaultContentConfiguration()
        configuration.text = post.title.capitalized
        configuration.secondaryText = post.body
        configuration.secondaryTextProperties.numberOfLines = 2

        cell.contentConfiguration = configuration
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        tableView.deselectRow(at: indexPath, animated: true)

        let selectedPost = posts[indexPath.row]
        let detailVC = PostDetailViewController(post: selectedPost)

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )
    }
}
