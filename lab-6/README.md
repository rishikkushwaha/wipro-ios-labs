# Lab 6: Network-Driven Directory

## Public Test API

API: JSONPlaceholder

Official API documentation:
https://jsonplaceholder.typicode.com/

Endpoint:
GET https://jsonplaceholder.typicode.com/posts?_limit=20

This public classroom-friendly API returns JSON objects representing posts.

## R1: API Selection
JSONPlaceholder is used as the public test API.
The app requests 20 posts.

## R2: Codable Models
Post.swift defines a Codable Post model with:
- userId
- id
- title
- body

## R3: URLSession and async/await
PostService uses:
- URLComponents to construct the URL and query parameter.
- URLRequest to configure the HTTP request.
- URLSession.shared.data(for:) to perform asynchronous networking.

## R4: JSON Decoding and Navigation
JSONDecoder decodes the response into [Post].
PostListView displays the directory.
PostDetailView displays an individual post.

## R5: Error Handling
The service handles:
- Invalid URL
- Invalid HTTP response
- Non-success HTTP status
- JSON decoding failure
- Empty results
- Network failure

## R6: Loading and Retry
PostViewModel publishes loading and error states.
The UI displays a ProgressView while loading and provides retry.

No successful network response is hard-coded.

## R7: Separation of Responsibilities
- Post.swift: Data model
- PostService.swift: Networking
- PostViewModel.swift: State and business logic
- PostListView.swift: Directory UI
- PostDetailView.swift: Detail UI
- NetworkError.swift: Network error definitions
