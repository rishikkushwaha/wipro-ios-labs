import SwiftUI

struct ContentView: View {

    @State private var baselineResult: BenchmarkResult?
    @State private var optimizedResult: BenchmarkResult?

    @State private var isRunning = false
    @State private var statusMessage = "Ready to run the performance experiment."

    private var improvementPercentage: Double? {
        guard let baseline = baselineResult,
              let optimized = optimizedResult,
              baseline.elapsedMilliseconds > 0 else {
            return nil
        }

        return (
            (baseline.elapsedMilliseconds - optimized.elapsedMilliseconds)
            / baseline.elapsedMilliseconds
        ) * 100
    }

    var body: some View {
        NavigationStack {
            List {

                Section("Performance Experiment") {
                    Text("Repeated String Processing")
                        .font(.title3.bold())

                    Text("""
                    Compare repeated lowercase conversion with
                    precomputed searchable values.
                    """)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                    Label("8,000 records", systemImage: "list.bullet")
                    Label("40 search iterations", systemImage: "repeat")
                    Label("Same search query: swift", systemImage: "magnifyingglass")
                }

                Section("Run Benchmark") {

                    Button {
                        runBenchmark(.baseline)
                    } label: {
                        Label(
                            "Run Baseline",
                            systemImage: "speedometer"
                        )
                    }
                    .disabled(isRunning)

                    Button {
                        runBenchmark(.optimized)
                    } label: {
                        Label(
                            "Run Optimized",
                            systemImage: "bolt.fill"
                        )
                    }
                    .disabled(isRunning)

                    if isRunning {
                        ProgressView("Running benchmark...")
                    }

                    Text(statusMessage)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Section("Baseline Results") {
                    if let result = baselineResult {
                        resultView(result)
                    } else {
                        Text("No baseline measurement yet.")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Optimized Results") {
                    if let result = optimizedResult {
                        resultView(result)
                    } else {
                        Text("No optimized measurement yet.")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Comparison") {
                    if let improvement = improvementPercentage {
                        Text(
                            String(
                                format: "Measured time difference: %.2f%%",
                                improvement
                            )
                        )
                        .font(.headline)

                        Text(
                            improvement >= 0
                                ? "The optimized run was faster in this measurement."
                                : "The optimized run was slower in this measurement."
                        )
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    } else {
                        Text("Run both benchmarks to compare results.")
                            .foregroundStyle(.secondary)
                    }
                }

                Section("Reset") {
                    Button("Clear Results", role: .destructive) {
                        baselineResult = nil
                        optimizedResult = nil
                        statusMessage = "Results cleared."
                    }
                    .disabled(isRunning)
                }
            }
            .navigationTitle("Lab 11")
        }
    }

    @ViewBuilder
    private func resultView(_ result: BenchmarkResult) -> some View {
        VStack(alignment: .leading, spacing: 8) {

            Text(
                String(
                    format: "%.3f ms",
                    result.elapsedMilliseconds
                )
            )
            .font(.title2.bold())
            .foregroundStyle(.blue)

            Text("Mode: \(result.mode.rawValue)")
            Text("Records: \(result.recordCount)")
            Text("Iterations: \(result.iterations)")
            Text("Total matches: \(result.matchCount)")
            Text("Checksum: \(result.checksum)")
        }
        .font(.caption)
        .textSelection(.enabled)
    }

    private func runBenchmark(_ mode: BenchmarkMode) {
        isRunning = true
        statusMessage = "Running \(mode.rawValue) benchmark..."

        Task {
            let result = await Task.detached(priority: .userInitiated) {
                PerformanceBenchmark.run(mode: mode)
            }.value

            switch mode {
            case .baseline:
                baselineResult = result
            case .optimized:
                optimizedResult = result
            }

            statusMessage = "\(mode.rawValue) benchmark completed."
            isRunning = false
        }
    }
}
