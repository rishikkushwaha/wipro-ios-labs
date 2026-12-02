import SwiftUI

struct EventRegistrationView: View {

    @State private var fullName = ""
    @State private var email = ""
    @State private var organization = ""
    @State private var selectedEvent = "iOS Development Workshop"
    @State private var attendeeCount = 1
    @State private var wantsUpdates = false
    @State private var additionalNotes = ""

    @State private var validationMessage = ""
    @State private var showSuccessAlert = false
    @State private var showValidationAlert = false

    @FocusState private var focusedField: Field?

    private enum Field {
        case name
        case email
        case organization
        case notes
    }

    private let events = [
        "iOS Development Workshop",
        "SwiftUI Bootcamp",
        "AI and Machine Learning",
        "Mobile App Development"
    ]

    private var trimmedName: String {
        fullName.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedEmail: String {
        email.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isRequiredInputPresent: Bool {
        !trimmedName.isEmpty && !trimmedEmail.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {

                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Join Our Event")
                            .font(.title2.weight(.bold))

                        Text("Complete the form below to reserve your place.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 8)
                }

                Section("Personal Information") {

                    TextField("Full Name *", text: $fullName)
                        .textContentType(.name)
                        .textInputAutocapitalization(.words)
                        .focused($focusedField, equals: .name)
                        .submitLabel(.next)
                        .onSubmit {
                            focusedField = .email
                        }

                    TextField("Email Address *", text: $email)
                        .keyboardType(.emailAddress)
                        .textContentType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .focused($focusedField, equals: .email)
                        .submitLabel(.next)
                        .onSubmit {
                            focusedField = .organization
                        }

                    TextField("Organization (Optional)", text: $organization)
                        .textInputAutocapitalization(.words)
                        .focused($focusedField, equals: .organization)
                }

                Section("Event Selection") {

                    Picker("Select Event", selection: $selectedEvent) {
                        ForEach(events, id: \.self) { event in
                            Text(event).tag(event)
                        }
                    }

                    Stepper(
                        "Number of Attendees: \(attendeeCount)",
                        value: $attendeeCount,
                        in: 1...5
                    )
                }

                Section("Preferences") {

                    Toggle(
                        "Receive Event Updates",
                        isOn: $wantsUpdates
                    )

                    VStack(alignment: .leading, spacing: 8) {
                        Text("Additional Notes")
                            .font(.subheadline.weight(.medium))

                        TextField(
                            "Tell us about your requirements (optional)",
                            text: $additionalNotes,
                            axis: .vertical
                        )
                        .lineLimit(3...6)
                        .focused($focusedField, equals: .notes)
                        .accessibilityLabel("Additional Notes")
                    }
                    .padding(.vertical, 5)
                }

                Section {

                    if !isRequiredInputPresent {
                        Label(
                            "Name and email are required to register.",
                            systemImage: "info.circle"
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    }

                    if !validationMessage.isEmpty {
                        Label(
                            validationMessage,
                            systemImage: "exclamationmark.circle"
                        )
                        .font(.caption)
                        .foregroundStyle(.red)
                        .fixedSize(horizontal: false, vertical: true)
                    }

                    Button(action: submitRegistration) {
                        HStack {
                            Spacer()
                            Text("Submit Registration")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(!isRequiredInputPresent)
                    .accessibilityHint(
                        "Enter your name and email address to enable registration."
                    )

                } header: {
                    Text("Registration")
                } footer: {
                    Text("* Required fields")
                }
            }
            .scrollDismissesKeyboard(.interactively)
            .navigationTitle("Event Registration")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()

                    Button("Done") {
                        focusedField = nil
                    }
                }
            }
            .alert("Registration Successful!", isPresented: $showSuccessAlert) {
                Button("Done", role: .cancel) {
                    resetForm()
                }
            } message: {
                Text(
                    "Thank you, \(trimmedName)! Your registration for \(selectedEvent) has been received."
                )
            }
            .alert("Check Your Details", isPresented: $showValidationAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(validationMessage)
            }
        }
    }

    private func submitRegistration() {
        focusedField = nil
        validationMessage = ""

        guard !isRequiredInputPresent else {
            validationMessage = "Please enter your name and email."
            showValidationAlert = true
            return
        }

        guard isValidEmail(trimmedEmail) else {
            validationMessage = "Please enter a valid email address."
            showValidationAlert = true
            return
        }

        showSuccessAlert = true
    }

    private func isValidEmail(_ value: String) -> Bool {
        let pattern = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#

        return value.range(
            of: pattern,
            options: .regularExpression
        ) != nil
    }

    private func resetForm() {
        fullName = ""
        email = ""
        organization = ""
        selectedEvent = events[0]
        attendeeCount = 1
        wantsUpdates = false
        additionalNotes = ""
        validationMessage = ""
    }
}

#Preview {
    EventRegistrationView()
}
