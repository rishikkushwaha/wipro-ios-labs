# Lab 7B: Storyboards, View Hierarchy, and Navigation

## UI Approach

This project uses programmatic UIKit instead of storyboards.

## R1: List and Detail Screens

CourseListViewController displays courses using UITableView.

CourseDetailViewController displays information about a selected course.

## R2: Passing the Selected Model

The selected Course object is passed through the detail controller initializer:

CourseDetailViewController(course: selectedCourse)

The detail controller stores the object in a private property.

No global variables or singleton storage are used.

## R3: Navigation

UINavigationController manages the screen navigation.

- pushViewController() opens the detail screen.
- The navigation bar Back button pops the detail screen.
- The list screen remains in the navigation stack.

## R4: View Hierarchy

The main hierarchy is:

UIWindow
└── UIHostingController
    └── UINavigationController
        └── CourseListViewController
            └── UIView
                └── UITableView

When a course is selected:

UINavigationController
├── CourseListViewController
│   └── UITableView
└── CourseDetailViewController
    └── UIView
        └── UIStackView
            ├── UILabel (Course Title)
            ├── UILabel (Instructor)
            ├── UILabel (Duration)
            └── UILabel (Description)

The UINavigationController manages the list and detail
view controllers in its navigation stack.

The list controller owns its table view.
The detail controller owns its stack view and labels.

## R5: Safe Setup

- No storyboard outlets are force-unwrapped.
- All UI controls are created programmatically.
- The detail controller has a designated initializer.
- init(coder:) returns nil because this controller is
  designed for programmatic creation.
- Optional navigationController access is safely handled.
