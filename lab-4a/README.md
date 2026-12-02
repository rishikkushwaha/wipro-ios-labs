# Lab 4A: MVC and MVVM

## R1–R3: Task List Implementations

The app provides the same task-list features in two tabs:
- Add a task after trimming whitespace and rejecting empty input.
- Mark a task as complete or pending.
- Delete tasks.
- Filter all, pending, and completed tasks.

The MVC tab uses a `TaskListModel` and a UIKit `MVCViewController`.
The MVVM tab uses a `TaskViewModel` and a SwiftUI `MVVMView`.

## R4: Separation of Responsibilities

In MVC, the model stores and updates task data. The view controller
handles user actions, asks the model to change data, and reloads the table.

In MVVM, the view model owns task state, validation, and filtering.
The SwiftUI view observes published state and renders the result.

## R5: Comparison

- **Testability:** The MVVM view model is easier to unit test because
  its task operations do not depend on UIKit controls. The MVC model can
  also be tested separately, but controller behavior needs UI-oriented tests.
- **Responsibility boundaries:** MVVM keeps task state and operations in
  the view model. In this compact MVC example, the controller also coordinates
  input validation feedback, table updates, and user interaction.
- **Wiring:** MVC connects UIKit controls and table-view delegate/data-source
  methods to the model. MVVM connects SwiftUI controls to observable
  view-model properties and methods.
- **When to choose:** MVC is familiar and can fit UIKit applications,
  especially when controllers remain focused. MVVM is useful when state
  and business logic should be separated from the UI and tested independently.

Both implementations are intentionally shown in one app so their structure
and state-update flow can be compared.
