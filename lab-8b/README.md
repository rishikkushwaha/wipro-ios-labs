# Lab 8B - Navigation and Basic Template

## R1 - App Entry Point

NavigationTemplateApp.swift contains the @main declaration.

The App protocol defines the application entry point.

WindowGroup creates the initial scene and displays CourseListView.

## R2 - NavigationStack and NavigationLink

CourseListView uses NavigationStack with a navigation path.

NavigationLink(value:) sends the selected Course model into the
navigation system.

navigationDestination(for:) determines which detail view should
be displayed for a Course value.

## R3 - Passing Selected Model

Course conforms to Hashable and Identifiable.

The selected Course is passed to:

CourseDetailView(course: course)

The detail screen displays the selected course's title, category,
instructor, description and duration.

## R4 - Toolbar and Back Navigation

The list toolbar contains a Home action that clears the navigation path.

The detail toolbar contains a bookmark action.

NavigationStack automatically provides back navigation when a
destination is pushed. The standard back button returns to the
previous screen.

## R5 - Viva Preparation

### 1. What is @main?
@main identifies the entry point of a Swift application.

### 2. What is the App protocol?
It defines the structure and behavior of a SwiftUI application.

### 3. What is WindowGroup?
It creates the application's window or scene and displays its root view.

### 4. Difference between App and View?
App defines the application lifecycle and entry point.
View defines an individual part of the user interface.

### 5. What is NavigationStack?
It manages a stack of views and supports navigation between them.

### 6. What is NavigationLink?
It creates an interactive link that navigates to another view.

### 7. How is data passed to a detail screen?
The selected Course model is passed as a value to CourseDetailView.

### 8. What is a navigation path?
It represents the sequence of navigation destinations in a NavigationStack.

### 9. What does removeAll() do?
It clears the navigation path and returns the user to the root view.

### 10. How does back navigation work?
NavigationStack automatically manages the navigation history.
The back button pops the current destination from the stack.

### 11. What is a toolbar?
A toolbar contains actions associated with the current screen.
