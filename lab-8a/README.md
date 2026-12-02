# Lab 8A - SwiftUI App Structure and Views

## Project: Course Explorer

A SwiftUI application that displays courses, categories and course details.

## R1 - Course Explorer

The application includes:
- Course Explorer title.
- Course cards.
- Category labels.
- Course detail screen.
- Course descriptions, duration and difficulty level.

## R2 - SwiftUI Components

The implementation demonstrates:
- VStack: Vertical content arrangement.
- HStack: Horizontal content arrangement.
- ZStack: Layered backgrounds and icons.
- ScrollView: Horizontal category scrolling and detail content.
- List: Course listing.
- Reusable custom views:
  - CourseCardView
  - CategoryLabelView
  - EmptyCoursesView
  - DetailInformationView
  - CourseDetailView

## R3 - Previews and Simulator

SwiftUI previews are provided for:
- Course cards.
- Category labels.
- Empty state.
- Course detail.
- Main course screen.

The app can also be run in the iOS Simulator.

## R4 - Readable View Structure

The main screen is separated into smaller reusable views.
Course data is kept in Course.swift.
The app entry point is CourseExplorerApp.swift.

## R5 - Empty State

CourseListView checks whether the courses array is empty.
If it is empty, EmptyCoursesView is displayed instead of the list.

## Run

Generate the project using XcodeGen:

xcodegen generate

Build using Xcode:

xcodebuild -project CourseExplorer.xcodeproj \
-scheme CourseExplorer \
-destination 'platform=iOS Simulator,name=iPhone 17' \
CODE_SIGNING_ALLOWED=NO build
