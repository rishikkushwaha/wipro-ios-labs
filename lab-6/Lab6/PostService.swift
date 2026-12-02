import Foundation

final class PostService {

    private let baseURL = "https://jsonplaceholder.typicode.com/posts"

    func fetchPosts() async throws -> [Post] {

        guard var components = URLComponents(string: baseURL) else {
            throw NetworkError.invalidURL
        }

        components.queryItems = [
            URLQueryItem(name: "_limit", value: "20")
        ]

        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 20
        request.setValue(
            "application/json",
            forHTTPHeaderField: "Accept"
        )

        let data: Data
        let response: URLResponse

        do {
            (data, response) = try await URLSession.shared.data(
                for: request
            )
        } catch is CancellationError {
            throw CancellationError()
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch {
            throw NetworkError.networkFailure(
                error.localizedDescription
            )
        }

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(httpResponse.statusCode)
        }

        let posts: [Post]

        do {
            posts = try JSONDecoder().decode([Post].self, from: data)
        } catch {
            throw NetworkError.decodingFailed
        }

        try Task.checkCancellation()

        guard !posts.isEmpty else {
            throw NetworkError.emptyResults
        }

        return posts
    }
}
