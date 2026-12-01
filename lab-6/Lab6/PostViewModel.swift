import Foundation

@MainActor
final class PostViewModel: ObservableObject {

    @Published private(set) var posts: [Post] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let service = PostService()

    func loadPosts() async {

        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let fetchedPosts = try await service.fetchPosts()
            try Task.checkCancellation()
            posts = fetchedPosts

        } catch is CancellationError {
            errorMessage = "Request cancelled."

        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
