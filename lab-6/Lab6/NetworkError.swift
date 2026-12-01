import Foundation

enum NetworkError: LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case decodingFailed
    case emptyResults
    case networkFailure(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The API URL is invalid."

        case .invalidResponse:
            return "The server returned an invalid response."

        case .httpError(let code):
            return "Server error. HTTP status code: \(code)"

        case .decodingFailed:
            return "Unable to decode the server response."

        case .emptyResults:
            return "No posts were found."

        case .networkFailure(let message):
            return "Network error: \(message)"
        }
    }
}
