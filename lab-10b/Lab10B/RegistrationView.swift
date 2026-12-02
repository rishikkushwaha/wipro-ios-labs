import SwiftUI

struct RegistrationView: View {

    @State private var name = ""
    @State private var email = ""
    @State private var resultMessage = ""
    @State private var isSuccess = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Information") {

                    TextField("Enter your name", text: $name)
                        .accessibilityIdentifier("registration.name")
                        .textContentType(.none)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()

                    TextField("Enter your email", text: $email)
                        .accessibilityIdentifier("registration.email")
                        .keyboardType(.emailAddress)
                        .textContentType(.none)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }

                Section {
                    Button("Submit Registration") {
                        submitRegistration()
                    }
                    .accessibilityIdentifier("registration.submit")
                }

                if !resultMessage.isEmpty {
                    Section("Registration Result") {
                        Text(resultMessage)
                            .accessibilityIdentifier("registration.result")
                            .foregroundStyle(isSuccess ? .green : .red)
                    }
                }

                Section {
                    Button("Reset Form") {
                        resetForm()
                    }
                    .accessibilityIdentifier("registration.reset")
                }
            }
            .navigationTitle("Registration")
        }
    }

    private func submitRegistration() {

        let trimmedName = name.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        let trimmedEmail = email.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedName.isEmpty else {
            showError("Please enter your name.")
            return
        }

        let parts = trimmedEmail.split(separator: "@")

        guard parts.count == 2,
              !parts[0].isEmpty,
              parts[1].contains("."),
              !parts[1].hasPrefix("."),
              !parts[1].hasSuffix(".") else {

            showError("Please enter a valid email address.")
            return
        }

        isSuccess = true
        resultMessage = "Registration successful for \(trimmedName)!"
    }

    private func showError(_ message: String) {
        isSuccess = false
        resultMessage = message
    }

    private func resetForm() {
        name = ""
        email = ""
        resultMessage = ""
        isSuccess = false
    }
}
