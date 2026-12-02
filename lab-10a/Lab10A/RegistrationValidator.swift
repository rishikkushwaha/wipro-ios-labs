import Foundation

struct RegistrationValidator {

    func validate(name: String, email: String) -> Bool {
        let trimmedName = name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let trimmedEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedName.isEmpty else {
            return false
        }

        let emailParts = trimmedEmail.split(separator: "@")

        guard emailParts.count == 2 else {
            return false
        }

        let localPart = emailParts[0]
        let domain = emailParts[1]

        guard !localPart.isEmpty else {
            return false
        }

        guard domain.contains("."),
              !domain.hasPrefix("."),
              !domain.hasSuffix(".") else {
            return false
        }

        return true
    }
}
