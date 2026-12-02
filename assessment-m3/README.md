# Milestone 3: Networking and UIKit

## Technologies
- Swift
- UIKit
- Auto Layout
- MVC
- URLSession
- Codable
- UITableView
- UINavigationController

## R1: UIKit Form and Validation

RegistrationViewController contains:
- Full name
- Email address
- Password

Validation checks:
- Name must not be empty.
- Email must have a valid format.
- Password must contain at least 6 characters.

Auto Layout positions the form elements.

## R2: JSON and Codable

Post.swift defines the Codable Post model.

PostService.swift performs an HTTP GET request using URLSession.
It checks the HTTP response and decodes JSON using JSONDecoder.

PostsViewController displays the decoded posts in UITableView.

API:
https://jsonplaceholder.typicode.com/posts

## R3: Loading, Empty and Failure States

PostsViewController implements:
- Loading: UIActivityIndicatorView.
- Empty: No posts available message.
- Failure: Error message and Retry button.

## R4: Navigation

Navigation flow:

Registration -> Posts List -> Post Details

UINavigationController manages the navigation stack.

## R5: Viva Preparation

### What is a View Hierarchy?
A tree-like structure in which views are arranged inside parent views.

### What is Auto Layout?
A constraint-based layout system that dynamically positions and sizes views.

### What is URLSession?
An Apple networking API used to perform HTTP requests.

### What is Codable?
A Swift type alias combining Encodable and Decodable.

### What is JSONDecoder?
It converts JSON data into Swift model objects.

### What is MVC?
- Model: Post and PostService.
- View: UIKit views and table cells.
- Controller: View controllers.

### What is UITableView?
A UIKit component that displays data in a vertically scrolling list.

### Why DispatchQueue.main.async?
UIKit interface updates must happen on the main thread.

### Why weak self?
It prevents a strong reference cycle in asynchronous closures.

### What is UINavigationController?
It manages a stack of view controllers and provides push/pop navigation.
