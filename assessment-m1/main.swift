import Foundation

// MARK: - R1: Gradebook

print("========== R1: GRADEBOOK ==========")

let students = ["Rahul", "Neha", "Amit", "Priya"]

var gradebook: [String: Int] = [
    "Rahul": 85,
    "Neha": 92,
    "Amit": 76
]

for student in students {
    if let mark = gradebook[student] {
        print("\(student): \(mark)")
    } else {
        print("\(student): Marks not available")
    }
}

let marks = Array(gradebook.values)

if !marks.isEmpty {
    let average = Double(marks.reduce(0, +)) / Double(marks.count)
    print("Average Marks: \(average)")
}


// MARK: - R2: Generic Stack

print("\n========== R2: GENERIC STACK ==========")

struct Stack<Element> {

    private var items: [Element] = []

    mutating func push(_ item: Element) {
        items.append(item)
    }

    mutating func pop() -> Element? {
        return items.popLast()
    }

    func peek() -> Element? {
        return items.last
    }

    var isEmpty: Bool {
        return items.isEmpty
    }
}

// Integer Stack

var numberStack = Stack<Int>()

numberStack.push(10)
numberStack.push(20)
numberStack.push(30)

print("Integer Stack Top:", numberStack.peek() ?? 0)
print("Removed Integer:", numberStack.pop() ?? 0)

// String Stack

var nameStack = Stack<String>()

nameStack.push("Rahul")
nameStack.push("Neha")

print("String Stack Top:", nameStack.peek() ?? "Empty")
print("Removed Name:", nameStack.pop() ?? "Empty")


// MARK: - R3: Retain Cycle and Weak Reference

print("\n========== R3: RETAIN CYCLE ==========")

class Teacher {

    let name: String
    var report: (() -> Void)?

    init(name: String) {
        self.name = name
        print("\(name) created")
    }

    func setupReport() {

        report = { [weak self] in

            guard let self = self else {
                print("Teacher no longer exists")
                return
            }

            print("Report prepared by \(self.name)")
        }
    }

    deinit {
        print("\(name) deallocated")
    }
}

var teacher: Teacher? = Teacher(name: "Mr. Sharma")

teacher?.setupReport()
teacher?.report?()

teacher = nil

/*
 Explanation:

 A strong reference cycle happens when two objects
 keep strong references to each other.

 A closure stored inside an object can also capture
 that object strongly, creating a retain cycle.

 Using [weak self] prevents the closure from keeping
 the object alive.

 Here, Teacher is successfully deallocated after
 teacher is set to nil.
*/


// MARK: - R4: Error Handling

print("\n========== R4: ERROR HANDLING ==========")

enum StudentValidationError: Error {
    case emptyName
    case invalidMarks
}

func validateStudent(name: String, marks: Int) throws {

    if name.trimmingCharacters(in: .whitespaces).isEmpty {
        throw StudentValidationError.emptyName
    }

    if marks < 0 || marks > 100 {
        throw StudentValidationError.invalidMarks
    }

    print("Student validation successful: \(name), Marks: \(marks)")
}

let testStudents = [
    ("Rahul", 85),
    ("", 75),
    ("Neha", 120)
]

for student in testStudents {

    do {
        try validateStudent(name: student.0, marks: student.1)
    } catch StudentValidationError.emptyName {
        print("Error: Student name cannot be empty.")
    } catch StudentValidationError.invalidMarks {
        print("Error: Marks must be between 0 and 100.")
    } catch {
        print("Unexpected error.")
    }
}


// MARK: - R5: Viva Preparation

/*
 1. STRUCT VS CLASS

 Struct:
 - Value type.
 - Each copy has its own independent value.
 - Does not support inheritance.

 Class:
 - Reference type.
 - Multiple variables can refer to the same object.
 - Supports inheritance and ARC.

 2. PROTOCOL VS INHERITANCE

 Protocol:
 - Defines properties and methods a type must implement.
 - A class, struct or enum can conform to protocols.
 - A type can conform to multiple protocols.

 Inheritance:
 - Allows one class to inherit properties and methods
   from another class.
 - Swift classes support single inheritance.

 3. MAP, FILTER AND REDUCE

 map:
 - Transforms every element in a collection.

 filter:
 - Selects elements that satisfy a condition.

 reduce:
 - Combines all elements into one final value.
*/

print("\nAll Milestone 1 requirements demonstrated.")