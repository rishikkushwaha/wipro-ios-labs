import Foundation

enum GradeError: Error, Equatable {
    case invalidScore
}

struct GradeCalculator {

    func calculateGrade(for score: Double) throws -> String {
        guard (0...100).contains(score) else {
            throw GradeError.invalidScore
        }

        switch score {
        case 90...100:
            return "A"
        case 80..<90:
            return "B"
        case 70..<80:
            return "C"
        case 60..<70:
            return "D"
        default:
            return "F"
        }
    }
}
