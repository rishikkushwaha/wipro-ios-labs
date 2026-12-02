# Lab 8D - SwiftUI Layout and Form Interaction

## Project: Event Registration

A SwiftUI event registration form demonstrating layout,
user interaction, validation and confirmation.

## R1 - Form Controls

The form includes:
- Full name TextField.
- Email TextField.
- Organization TextField.
- Event Picker.
- Attendee Stepper.
- Updates Toggle.
- Additional notes TextField.
- Submit Button.

## R2 - SwiftUI Layout

The application uses:
- Form for structured form layout.
- Section for grouping related fields.
- VStack for vertically arranged content.
- HStack for button and header alignment.
- Padding for spacing.
- fixedSize for multiline validation messages.

## R3 - Validation and Confirmation

Validation:
- Name cannot be empty.
- Email cannot be empty.
- Email must follow a valid email format.

Invalid email displays a validation alert.

Successful submission displays a confirmation alert.

The form resets after the user dismisses the success alert.

## R4 - Disabled States

The Submit button remains disabled until both required fields
contain non-whitespace characters.

An inline message explains which fields are required.

## R5 - Layout Testing

Test:
1. Empty name and email.
2. Whitespace-only input.
3. Invalid email.
4. Long name and organization.
5. Long additional notes.
6. Keyboard presentation and dismissal.
7. Small-screen simulator layout.
8. Successful submission.

The Form is scrollable, and the notes field supports multiple lines.

## Run

Generate:
xcodegen generate

Build:
xcodebuild -project EventRegistration.xcodeproj \
-scheme EventRegistration \
-destination 'platform=iOS Simulator,name=iPhone 17' \
CODE_SIGNING_ALLOWED=NO build
