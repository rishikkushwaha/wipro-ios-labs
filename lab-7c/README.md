# Lab 7C: UI Controls and View Lifecycle

## R1: UI Controls
The application uses UITextField, UISwitch, UISegmentedControl,
UISlider and UIButton.

## R2: Dynamic Summary
The summary panel updates whenever the name, notification setting,
experience level or course progress changes.

## R3: View Lifecycle
Both screens log:
- viewDidLoad
- viewWillAppear
- viewDidAppear
- viewWillDisappear
- viewDidDisappear

Navigation between the two screens demonstrates the lifecycle callbacks.

## R4: Lifecycle Responsibilities

### viewDidLoad
Used for one-time setup:
- Create and configure UI controls.
- Set up layout constraints.
- Configure initial values and event handlers.

### viewWillAppear
Used for refresh operations:
- Refresh displayed information.
- Update information that may have changed while another screen was visible.

### Why?
viewDidLoad normally runs once during a view controller's lifetime.
viewWillAppear can run repeatedly whenever the screen is about to appear.

## R5: Keyboard and Layout
The scroll view is constrained to the keyboard layout guide.
It adjusts its available height when the keyboard appears.
Interactive keyboard dismissal and tapping outside the text field
allow the keyboard to be dismissed.
