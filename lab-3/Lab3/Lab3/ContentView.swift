import SwiftUI
import UIKit

// MARK: - Main Screen

struct ContentView: View {

    @State private var selectedFramework = "SwiftUI"

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Picker("Select Framework", selection: $selectedFramework) {
                    Text("SwiftUI").tag("SwiftUI")
                    Text("UIKit").tag("UIKit")
                }
                .pickerStyle(.segmented)

                if selectedFramework == "SwiftUI" {
                    SwiftUIScreen()
                } else {
                    UIKitScreen()
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Lab 3")
        }
    }
}

// MARK: - R1 and R2: SwiftUI Implementation

struct SwiftUIScreen: View {

    @State private var number = ""
    @State private var result = "Result will appear here"

    var body: some View {
        VStack(spacing: 20) {

            Text("Simple Calculator")
                .font(.title)
                .bold()

            TextField("Enter a number", text: $number)
                .keyboardType(.numberPad)
                .textFieldStyle(.roundedBorder)

            Button("Calculate") {

                if let value = Int(number) {
                    result = "Result: \(value * 2)"
                } else {
                    result = "Please enter a valid number"
                }
            }
            .buttonStyle(.borderedProminent)

            Text(result)
                .font(.headline)
        }
        .padding()
    }
}

// MARK: - R1 and R3: UIKit Implementation

struct UIKitScreen: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> CalculatorViewController {
        CalculatorViewController()
    }

    func updateUIViewController(
        _ controller: CalculatorViewController,
        context: Context
    ) {
    }
}

class CalculatorViewController: UIViewController {

    let titleLabel = UILabel()
    let numberField = UITextField()
    let calculateButton = UIButton(type: .system)
    let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground

        // Title
        titleLabel.text = "Simple Calculator"
        titleLabel.font = .boldSystemFont(ofSize: 24)
        titleLabel.textAlignment = .center

        // Text Field
        numberField.placeholder = "Enter a number"
        numberField.borderStyle = .roundedRect
        numberField.keyboardType = .numberPad

        // Button
        calculateButton.setTitle("Calculate", for: .normal)

        calculateButton.addTarget(
            self,
            action: #selector(calculateResult),
            for: .touchUpInside
        )

        // Result Label
        resultLabel.text = "Result will appear here"
        resultLabel.textAlignment = .center
        resultLabel.font = .systemFont(ofSize: 18)

        // Layout
        let stack = UIStackView(arrangedSubviews: [
            titleLabel,
            numberField,
            calculateButton,
            resultLabel
        ])

        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 25
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -25
            ),
            stack.centerYAnchor.constraint(
                equalTo: view.centerYAnchor
            )
        ])
    }

    // Button Action
    @objc func calculateResult() {

        if let value = Int(numberField.text ?? "") {
            resultLabel.text = "Result: \(value * 2)"
        } else {
            resultLabel.text = "Please enter a valid number"
        }
    }
}

// MARK: - R4: Comparison

/*
 1. Amount of Code:
    SwiftUI requires less code.
    UIKit generally requires more code.

 2. State Updates:
    SwiftUI uses @State for automatic UI updates.
    UIKit requires manual UI updates.

 3. Layout:
    SwiftUI uses a declarative approach.
    UIKit uses an imperative approach.

 4. Previews:
    SwiftUI supports built-in previews.
    UIKit commonly uses Simulator and storyboard previews.

 5. Interoperability:
    SwiftUI integrates UIKit using UIViewControllerRepresentable.
    UIKit integrates SwiftUI using UIHostingController.
*/

// MARK: - R5: Recommendation

/*
 SwiftUI:
 Recommended for new applications, simpler layouts
 and faster development.

 UIKit:
 Recommended for existing UIKit applications,
 legacy projects and UIKit-specific requirements.

 Both frameworks can be used together.
*/

#Preview {
    ContentView()
}