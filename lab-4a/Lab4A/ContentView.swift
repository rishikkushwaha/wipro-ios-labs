import SwiftUI
import UIKit

// MARK: - TASK MODEL

struct TaskItem: Identifiable {
    let id = UUID()
    var title: String
    var isCompleted = false
}

enum TaskFilter: String, CaseIterable {
    case all = "All"
    case pending = "Pending"
    case completed = "Completed"
}

// MARK: - MVC MODEL

class TaskListModel {

    private(set) var tasks: [TaskItem] = []

    func addTask(_ title: String) -> Bool {
        let name = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty else { return false }

        tasks.append(TaskItem(title: name))
        return true
    }

    func toggleTask(_ id: UUID) {
        guard let index = tasks.firstIndex(where: { $0.id == id }) else { return }
        tasks[index].isCompleted.toggle()
    }

    func deleteTask(_ id: UUID) {
        tasks.removeAll { $0.id == id }
    }

    func filteredTasks(_ filter: TaskFilter) -> [TaskItem] {
        switch filter {
        case .all: return tasks
        case .pending: return tasks.filter { !$0.isCompleted }
        case .completed: return tasks.filter { $0.isCompleted }
        }
    }
}

// MARK: - MVC VIEW CONTROLLER

class MVCViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    private let model = TaskListModel()
    private var currentFilter: TaskFilter = .all

    private let inputField = UITextField()
    private let tableView = UITableView()
    private let filterControl = UISegmentedControl(
        items: TaskFilter.allCases.map { $0.rawValue }
    )

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    private func setupUI() {
        view.backgroundColor = .systemBackground

        let title = UILabel()
        title.text = "MVC Task List"
        title.font = .boldSystemFont(ofSize: 26)

        inputField.placeholder = "Enter a task"
        inputField.borderStyle = .roundedRect

        let addButton = UIButton(type: .system)
        addButton.setTitle("Add Task", for: .normal)
        addButton.addTarget(self, action: #selector(addTask), for: .touchUpInside)

        filterControl.selectedSegmentIndex = 0
        filterControl.addTarget(self, action: #selector(changeFilter), for: .valueChanged)

        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "TaskCell")

        let stack = UIStackView(arrangedSubviews: [
            title, inputField, addButton, filterControl, tableView
        ])

        stack.axis = .vertical
        stack.spacing = 15
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            stack.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
    }

    @objc private func addTask() {
        guard model.addTask(inputField.text ?? "") else {
            showError()
            return
        }

        inputField.text = ""
        tableView.reloadData()
    }

    @objc private func changeFilter() {
        currentFilter = TaskFilter.allCases[filterControl.selectedSegmentIndex]
        tableView.reloadData()
    }

    private func showError() {
        let alert = UIAlertController(
            title: "Invalid Task",
            message: "Please enter a task name.",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        model.filteredTasks(currentFilter).count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TaskCell", for: indexPath)
        let task = model.filteredTasks(currentFilter)[indexPath.row]

        cell.textLabel?.text = task.title
        cell.accessoryType = task.isCompleted ? .checkmark : .none
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let task = model.filteredTasks(currentFilter)[indexPath.row]
        model.toggleTask(task.id)
        tableView.reloadData()
        tableView.deselectRow(at: indexPath, animated: true)
    }

    func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {

        let task = model.filteredTasks(currentFilter)[indexPath.row]

        let delete = UIContextualAction(style: .destructive, title: "Delete") {
            [weak self] _, _, completion in

            guard let self = self else {
                completion(false)
                return
            }

            self.model.deleteTask(task.id)
            self.tableView.reloadData()
            completion(true)
        }

        return UISwipeActionsConfiguration(actions: [delete])
    }
}

// MARK: - MVC VIEW

struct MVCView: UIViewControllerRepresentable {

    func makeUIViewController(context: Context) -> MVCViewController {
        MVCViewController()
    }

    func updateUIViewController(_ controller: MVCViewController, context: Context) {}
}

// MARK: - MVVM VIEW MODEL

class TaskViewModel: ObservableObject {

    @Published private(set) var tasks: [TaskItem] = []
    @Published var selectedFilter: TaskFilter = .all

    var filteredTasks: [TaskItem] {
        switch selectedFilter {
        case .all: return tasks
        case .pending: return tasks.filter { !$0.isCompleted }
        case .completed: return tasks.filter { $0.isCompleted }
        }
    }

    func addTask(_ title: String) -> Bool {
        let name = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !name.isEmpty else { return false }

        tasks.append(TaskItem(title: name))
        return true
    }

    func toggleTask(_ task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isCompleted.toggle()
    }

    func deleteTask(_ task: TaskItem) {
        tasks.removeAll { $0.id == task.id }
    }
}

// MARK: - MVVM VIEW

struct MVVMView: View {

    @StateObject private var viewModel = TaskViewModel()
    @State private var newTask = ""
    @State private var showError = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {

                HStack {
                    TextField("Enter a task", text: $newTask)
                        .textFieldStyle(.roundedBorder)

                    Button("Add") {
                        if viewModel.addTask(newTask) {
                            newTask = ""
                        } else {
                            showError = true
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)

                Picker("Filter", selection: $viewModel.selectedFilter) {
                    ForEach(TaskFilter.allCases, id: \.self) { filter in
                        Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                List {
                    ForEach(viewModel.filteredTasks) { task in
                        HStack {
                            Button {
                                viewModel.toggleTask(task)
                            } label: {
                                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(task.isCompleted ? .green : .secondary)
                            }
                            .buttonStyle(.plain)

                            Text(task.title)
                                .strikethrough(task.isCompleted)
                        }
                    }
                    .onDelete { offsets in
                        let selected = offsets.map { viewModel.filteredTasks[$0] }
                        for task in selected {
                            viewModel.deleteTask(task)
                        }
                    }
                }
            }
            .navigationTitle("MVVM Task List")
            .alert("Invalid Task", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Please enter a task name.")
            }
        }
    }
}

// MARK: - MAIN VIEW

struct ContentView: View {

    var body: some View {
        TabView {
            MVCView()
                .tabItem {
                    Label("MVC", systemImage: "list.bullet")
                }

            MVVMView()
                .tabItem {
                    Label("MVVM", systemImage: "square.stack")
                }
        }
    }
}

#Preview {
    ContentView()
}
