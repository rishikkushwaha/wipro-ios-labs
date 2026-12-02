import Foundation

enum PostServiceError: LocalizedError {
    case invalidURL
    case invalidResponse
    case serverError(Int)
    case missingData

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL."
        case .invalidResponse:
            return "Invalid server response."
        case .serverError(let code):
            return "Server returned status code \(code)."
        case .missingData:
            return "No data received from the server."
        }
    }
}

final class PostService {

    func fetchPosts(
        completion: @escaping (Result<[Post], Error>) -> Void
    ) {
        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/posts"
        ) else {
            completion(.failure(PostServiceError.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            if let error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse else {
                completion(.failure(PostServiceError.invalidResponse))
                return
            }

            guard (200...299).contains(httpResponse.statusCode) else {
                completion(
                    .failure(PostServiceError.serverError(httpResponse.statusCode))
                )
                return
            }

            guard let data else {
                completion(.failure(PostServiceError.missingData))
                return
            }

            do {
                let posts = try JSONDecoder().decode([Post].self, from: data)
                completion(.success(posts))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
}
