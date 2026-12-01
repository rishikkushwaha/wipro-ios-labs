# Lab 5C: Task Groups and Structured Concurrency

## R1: Independent Requests
Five course IDs are fetched independently. Each request simulates a two-second network delay.

## R2: Task Groups
withThrowingTaskGroup launches child tasks concurrently and gathers their results.

## R3: Sequential vs Concurrent
Sequential requests run one after another. Concurrent requests run together.
Expected approximate times:
- Sequential: 10 seconds
- Concurrent: 2 seconds

Actual timing may vary.

## R4: Failure Handling
This implementation uses partial results.
Course 103 intentionally fails. Other successful course results are retained.
Ordinary child errors are handled individually instead of failing the entire group.

## R5: Cancellation and Task Lifetime
A task group has a structured lifetime.
The parent task waits for its child tasks to finish.
Cancellation of the parent propagates to child tasks.
Task.sleep throws CancellationError when cancelled.
The operation checks cancellation before continuing.

The stored operationTask allows the user to cancel the parent operation.
Child tasks do not outlive their task group.
