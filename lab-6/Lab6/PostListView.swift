import SwiftUI

struct PostListView: View {

    @StateObject private var viewModel = PostViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.posts.isEmpty {
                    ProgressView("Loading posts...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)

                } else if let error = viewModel.errorMessage,
                          viewModel.posts.isEmpty {
                    errorView(error)

                } else if viewModel.posts.isEmpty {
                    ContentUnavailableView(
                        "No Posts",
                        systemImage: "tray",
                        description: Text("No posts are currently available.")
                    )

                } else {
                    postList
                }
            }
            .navigationTitle("Posts Directory")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task {
                            await viewModel.loadPosts()
                        }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .disabled(viewModel.isLoading)
                }
            }
            .task {
                if viewModel.posts.isEmpty {
                    await viewModel.loadPosts()
                }
            }
        }
    }

    private var postList: some View {
        List(viewModel.posts) { post in
            NavigationLink {
                PostDetailView(post: post)
            } label: {
                VStack(alignment: .leading, spacing: 6) {
                    Text(post.title.capitalized)
                        .font(.headline)
                        .lineLimit(2)

                    Text("Post ID: \(post.id) • User ID: \(post.userId)")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Text(post.body)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                .padding(.vertical, 5)
            }
        }
        .overlay(alignment: .top) {
            if viewModel.isLoading {
                ProgressView()
                    .padding()
            }
        }
        .refreshable {
            await viewModel.loadPosts()
        }
    }

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 40))
                .foregroundStyle(.red)

            Text("Something went wrong")
                .font(.headline)

            Text(message)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Button("Retry") {
                Task {
                    await viewModel.loadPosts()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
