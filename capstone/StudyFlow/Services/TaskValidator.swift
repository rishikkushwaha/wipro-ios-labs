import Foundation

enum TaskValidationError: LocalizedError, Equatable {
    case invalidTitle
    case emptySubject

    var errorDescription: String? {
        switch self {
        case .invalidTitle:
            return "Title must contain between 3 and 60 characters."
        case .emptySubject:
            return "Please enter a subject."
        }
    }
}

struct TaskValidator {
    static func validate(title: String, subject: String) -> Result<Void, TaskValidationError> {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanSubject = subject.trimmingCharacters(in: .whitespacesAndNewlines)

        guard (3...60).contains(cleanTitle.count) else {
            return .failure(.invalidTitle)
        }

        guard !cleanSubject.isEmpty else {
            return .failure(.emptySubject)
        }

        return .success(())
    }
}
