import Foundation

enum BenchmarkMode: String {
    case baseline = "Baseline"
    case optimized = "Optimized"
}

struct BenchmarkResult {
    let mode: BenchmarkMode
    let elapsedMilliseconds: Double
    let matchCount: Int
    let checksum: Int
    let recordCount: Int
    let iterations: Int
}

enum PerformanceBenchmark {

    static let records = SearchRecord.generate(count: 8000)

    static let searchQueries = [
        "swift",
        "networking",
        "testing",
        "performance",
        "development"
    ]

    static let iterations = 40

    static func run(mode: BenchmarkMode) -> BenchmarkResult {

        let query = "swift"

        let start = DispatchTime.now().uptimeNanoseconds

        var totalMatches = 0
        var checksum = 0

        switch mode {

        case .baseline:

            for _ in 0..<iterations {
                let matches = records.filter { record in
                    record.title.lowercased().contains(query)
                }

                totalMatches += matches.count

                for record in matches {
                    checksum &+= record.id
                }
            }

        case .optimized:

            // Prepare searchable values once, outside the timed loop.
            let normalizedTitles = records.map {
                $0.title.lowercased()
            }

            for _ in 0..<iterations {
                var matches = 0

                for index in normalizedTitles.indices {
                    if normalizedTitles[index].contains(query) {
                        matches += 1
                        checksum &+= records[index].id
                    }
                }

                totalMatches += matches
            }
        }

        let end = DispatchTime.now().uptimeNanoseconds

        let elapsed = Double(end - start) / 1_000_000

        return BenchmarkResult(
            mode: mode,
            elapsedMilliseconds: elapsed,
            matchCount: totalMatches,
            checksum: checksum,
            recordCount: records.count,
            iterations: iterations
        )
    }
}
