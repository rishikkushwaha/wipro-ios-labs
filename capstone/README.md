# StudyFlow

## Project Overview

StudyFlow is a student productivity application built using SwiftUI. It helps students manage study tasks, track progress, and view productivity insights.

## Features

- Dashboard showing study task statistics.
- Task list with task details.
- Add new study tasks.
- Mark tasks as completed.
- Delete tasks.
- View productivity insights.
- Validate task titles and subjects.
- Save tasks using UserDefaults.

## Architecture

The application follows the MVVM (Model-View-ViewModel) architecture.

```text
StudyFlowApp
    |
    v
ContentView
    |
    +--- DashboardView
    |
    +--- TaskListView
    |       |
    |       +--- TaskDetailView
    |       |
    |       +--- AddTaskView
    |
    +--- InsightsView
             |
             v
        TaskViewModel
             |
       +-----+------+
       |            |
       v            v
   TaskService  TaskInsights
       |
       v
   StudyTask
```

## Technologies Used

- Swift
- SwiftUI
- MVVM Architecture
- UserDefaults
- XCTest
- XcodeGen

## Requirements

- macOS
- Xcode
- XcodeGen

## Generate Xcode Project

Run: `xcodegen generate`

## Build Application

Run the build command after generating the Xcode project.

## Run Unit Tests

Run the XCTest suite using Xcode or the terminal.

## Screenshots and Demo

Add screenshots of the running application and a short demonstration video before final submission.

## Author

Rishik Kushwaha
