import SwiftUI

struct RegistrationView: View {

    @State private var name = ""
    @State private var email = ""
    @State private var selectedCourse = Course.samples[0].title
    @State private var notes = ""

    @State private var isLoading = false
    @State private var submissionState: SubmissionState = .idle

    private var isValidEmail: Bool {
        let parts = email.trimmingCharacters(in: .whitespacesAndNewlines)
            .split(separator: "@")

        guard parts.count == 2 else {
            return false
        }

        let domain = parts[1]

        return !parts[0].isEmpty &&
            domain.contains(".") &&
            !domain.hasPrefix(".") &&
            !domain.hasSuffix(".")
    }

    private var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        isValidEmail &&
        !isLoading
    }

    var body: some View {
        Form {
            Section("Personal Information") {
                TextField("Full name", text: $name)
                    .textContentType(.name)

                TextField("Email address", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
            }

            Section("Course Selection") {
                Picker("Select a course", selection: $selectedCourse) {
                    ForEach(Course.samples) { course in
                        Text(course.title)
                            .tag(course.title)
                    }
                }
            }

            Section("Additional Information") {
                TextField(
                    "Tell us something about yourself",
                    text: $notes,
                    axis: .vertical
                )
                .lineLimit(3...5)
            }

            Section {
                Button {
                    Task {
                        await submitRegistration()
                    }
                } label: {
                    HStack {
                        Spacer()

                        if isLoading {
                            ProgressView()
                                .padding(.trailing, 6)

                            Text("Submitting...")
                        } else {
                            Text("Submit Registration")
                        }

                        Spacer()
                    }
                }
                .disabled(!canSubmit)
            }

            if case .success(let message) = submissionState {
                Section {
                    Label(message, systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                }
            }

            if case .failure(let message) = submissionState {
                Section {
                    Label(message, systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.red)
                }
            }

            if case .success = submissionState {
                Section {
                    Button("Register Another Student") {
                        resetForm()
                    }
                }
            }
        }
        .navigationTitle("Registration")
        .navigationBarTitleDisplayMode(.inline)
    }

    @MainActor
    private func submitRegistration() async {
        guard canSubmit else {
            submissionState = .failure(
                "Please enter a valid name and email address."
            )
            return
        }

        isLoading = true
        submissionState = .idle

        try? await Task.sleep(for: .seconds(2))

        isLoading = false

        // Use an email containing "error" to demonstrate the error state.
        if email.localizedCaseInsensitiveContains("error") {
            submissionState = .failure(
                "Registration failed. Please try again."
            )
        } else {
            submissionState = .success(
                "Registration successful for \(name)!"
            )
        }
    }

    private func resetForm() {
        name = ""
        email = ""
        selectedCourse = Course.samples[0].title
        notes = ""
        submissionState = .idle
    }
}

private enum SubmissionState {
    case idle
    case success(String)
    case failure(String)
}
