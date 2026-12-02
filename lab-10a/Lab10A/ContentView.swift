import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = CourseViewModel()

    private let gradeCalculator = GradeCalculator()
    private let validator = RegistrationValidator()

    @State private var score = "85"
    @State private var gradeResult = ""
    @State private var studentName = ""
    @State private var studentEmail = ""
    @State private var validationResult = ""

    var body: some View {
        NavigationStack {
            List {
                Section("Grade Calculator") {
                    TextField("Enter score (0-100)", text: $score)
                        .keyboardType(.decimalPad)

                    Button("Calculate Grade") {
                        calculateGrade()
                    }

                    if !gradeResult.isEmpty {
                        Text(gradeResult)
                            .foregroundStyle(.blue)
                    }
                }

                Section("Registration Validation") {
                    TextField("Student name", text: $studentName)

                    TextField("Email address", text: $studentEmail)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    Button("Validate Registration") {
                        let isValid = validator.validate(
                            name: studentName,
                            email: studentEmail
                        )

                        validationResult = isValid
                            ? "Registration details are valid."
                            : "Please enter valid registration details."
                    }

                    if !validationResult.isEmpty {
                        Text(validationResult)
                            .foregroundStyle(
                                validationResult.contains("valid.")
                                    ? .green
                                    : .red
                            )
                    }
                }

                Section("Courses - View Model") {
                    Button("Load Courses") {
                        viewModel.loadCourses()
                    }

                    if viewModel.isLoading {
                        ProgressView("Loading courses...")
                    }

                    if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                    }

                    ForEach(viewModel.courses) { course in
                        VStack(alignment: .leading) {
                            Text(course.name)
                                .font(.headline)

                            Text("Instructor: \(course.instructor)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Lab 10A")
        }
    }

    private func calculateGrade() {
        guard let value = Double(score) else {
            gradeResult = "Please enter a valid number."
            return
        }

        do {
            let grade = try gradeCalculator.calculateGrade(for: value)
            gradeResult = "Grade: \(grade)"
        } catch {
            gradeResult = "Score must be between 0 and 100."
        }
    }
}
