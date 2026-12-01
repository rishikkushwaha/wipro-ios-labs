# Milestone 2: Architecture and Concurrency

## R1: MVVM

Model:
- TaskItem stores task information.
- DashboardData stores fetched dashboard information.

View:
- TaskListView displays the task list and dashboard.

ViewModel:
- TaskListViewModel manages task operations, filtering and dashboard state.
- Business logic is kept outside the View.

Unit tests:
- Adding tasks
- Rejecting empty tasks
- Completing tasks
- Deleting tasks
- Filtering tasks

## R2: Concurrent Data Sources

The dashboard fetches courses and announcements independently.

async let starts both asynchronous operations.
Both results are awaited together and combined into DashboardData.

## R3: Application States

- Loading: request is running.
- Success: both data sources returned successfully.
- Error: a data source failed.
- Cancellation: the user cancelled the parent task.

## R4: Main Actor

UI state belongs on the main actor because UI changes must be serialized
with the main thread's UI work.

TaskListViewModel is marked @MainActor.
Its published properties are therefore updated on the main actor.

## R5: Concurrency Comparison

GCD:
Grand Central Dispatch schedules work on dispatch queues.
Useful for background work and main-queue UI updates.

async/await:
Provides readable syntax for asynchronous functions.
An async function can suspend while waiting for work.

Task:
Creates and runs an asynchronous unit of work.
A Task can be stored and cancelled.

Task groups:
Run multiple child tasks concurrently under a structured parent task.
The parent waits for child tasks to finish.

async let:
A concise way to start a fixed number of independent asynchronous
operations and await their results together.

## Cancellation

The dashboard Task is stored by the ViewModel.
The Cancel button calls cancel() on that task.
Task.sleep and Task.checkCancellation cooperate with cancellation.
Structured concurrency manages the lifetime of the child operations.
