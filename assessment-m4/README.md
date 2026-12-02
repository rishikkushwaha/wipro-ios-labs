# Milestone 4 - SwiftUI and Configuration

Application: CourseHub

## R1 - SwiftUI List and Detail Navigation

CourseHub uses NavigationStack for navigation.

The main screen displays a list of courses.
Selecting a course opens CourseDetailView.

NavigationLink(value:) passes the selected Course.
navigationDestination(for:) presents its detail screen.

## R2 - State and Favourite Synchronization

CourseStore is an ObservableObject.

It uses:
- @Published courses
- @Published favoriteIDs
- @StateObject in CourseHubApp
- @EnvironmentObject in ContentView and CourseDetailView
- @State for local view state
- @Binding for favourite controls

The favourite state is stored centrally in CourseStore.

When a user changes a favourite in the list or detail screen,
the shared store publishes the change and both screens update.

## R3 - Validated Registration Form

RegistrationView includes:
- Full name input
- Email input
- Course selection
- Additional notes
- Name and email validation
- Disabled submit button for invalid input
- Loading indicator
- Success state
- Error state
- Form reset

The submission is simulated locally with a short delay.
An email containing "error" demonstrates the error state.
This is a demonstration, not a real server registration.

## R4 - Application Configuration

App entry point:
CourseHubApp.swift

The @main attribute identifies the application entry point.
The App conformer defines the application scene using WindowGroup.

Bundle identifier:
com.rishikk.wipro.coursehub

Marketing version:
1.0

Build number:
1

Deployment target:
iOS 17.0

Signing:
Automatic signing configured in the application target.

Privacy:
The application does not request camera, microphone,
location, contacts or photo-library access.

No sensitive permission usage descriptions are required.
If a future feature requires a protected resource, its
corresponding Info.plist usage description must be added
and permission denial must be handled gracefully.

## Configuration Scope

Project-level settings:
- Swift language version
- Shared project build settings

Target-level settings:
- Bundle identifier
- Product name
- Deployment target
- Device family
- Signing style
- Generated Info.plist properties

Build configurations:
Debug and Release can define different optimization,
debug information and compilation settings.

## R5 - Viva Notes

### 1. What is @State?

@State stores local, value-type state owned by a SwiftUI View.

When its value changes, SwiftUI updates the affected interface.

Example:
@State private var searchText = ""

### 2. What is @Binding?

@Binding provides a reference to state owned by another view.

It allows a child view to read and modify that state.

Example:
@Binding var isFavorite: Bool

### 3. Difference between @State and @Binding

@State owns the state.
@Binding accesses state owned somewhere else.

### 4. What is the App protocol?

The App protocol defines the entry point and scene structure
of a SwiftUI application.

The @main attribute identifies the starting App type.

### 5. What is WindowGroup?

WindowGroup defines the main scene of the application
and hosts its root view.

### 6. What is a SwiftUI View?

A View describes a part of the user interface.

Its body property declares the interface using SwiftUI views.

### 7. How does NavigationStack work?

NavigationStack manages a navigation hierarchy.

NavigationLink navigates to another destination, while
navigationDestination defines how a destination is displayed.

### 8. How are favourites synchronized?

CourseStore is shared using EnvironmentObject.
Its Published properties notify observing views when
the favourite collection changes.

### 9. Why use @StateObject?

@StateObject creates and owns an ObservableObject for
the lifetime of the view that owns it.

### 10. Why use @EnvironmentObject?

EnvironmentObject allows multiple views to access a shared
ObservableObject without passing it through every initializer.

### 11. Why validate a form?

Validation prevents incomplete or incorrectly formatted
information from being submitted.

### 12. What are loading, success and error states?

Loading indicates an operation is in progress.
Success indicates the operation completed.
Error communicates that the operation failed.
