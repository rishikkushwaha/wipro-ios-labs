# Lab 8C - State Management

## Technologies
- SwiftUI
- ObservableObject
- @Published
- @StateObject
- @ObservedObject
- @EnvironmentObject
- @State
- @Binding

## R1 - Local View State

CourseListView uses @State for:
- searchText
- showFavoritesOnly

CourseDetailView uses @State for showDescription.

These values are local to their respective views.

## R2 - Shared Observable Model

CourseStore is an ObservableObject.

It contains:
- Shared course collection.
- Favourite course IDs.
- Computed favourite course list.
- Functions to add and remove favourites.

@Published notifies observing views when shared data changes.

The app creates CourseStore with @StateObject at its root.
Child screens access it using @EnvironmentObject.

## R3 - Bindings

CourseRowView receives:

@Binding var isFavorite: Bool

The parent creates a Binding using favoriteBinding(for:).

The child can change the parent's shared favourite state
through this binding.

## R4 - Favourite Synchronization

Users can add and remove favourites from:
- Course list rows.
- Course detail screen.

Both screens read and update the same CourseStore.

The favourites filter displays only favourite courses.
Removing the last favourite displays an empty state.

## R5 - Viva Notes

### 1. What is @State?
@State stores local, view-owned state. SwiftUI updates the view
when the value changes.

### 2. What is ObservableObject?
It is a protocol for reference-type models that publish changes
to observing views.

### 3. What is @Published?
It marks properties whose changes should notify observers.

### 4. What is @StateObject?
It creates and manages an observable object owned by a view.
The object is retained across view updates.

### 5. What is @ObservedObject?
It observes an observable object owned elsewhere.

### 6. What is @EnvironmentObject?
It provides a shared observable object to descendant views
without passing it through every initializer.

### 7. What is @Binding?
It provides read/write access to state owned by another view.

### 8. When should state remain local?
Use local state when only one view needs the value,
such as a search field or an expanded description.

### 9. When should state be shared?
Use shared state when multiple views need to read or modify
the same data, such as course favourites.

### 10. Why use a single CourseStore?
It keeps favourite state consistent between the list and detail screens.

### 11. Difference between @State and @Binding?
@State owns the value. @Binding accesses a value owned elsewhere.
