# Lab 11 - Instruments: Measure, Diagnose, Improve

## R1 - Repeatable Workload

The Performance Lab application generates 8,000 deterministic
records and runs a search workload for 40 iterations.

Both benchmark modes use:
- The same records.
- The same search query: swift.
- The same iteration count.
- The same result and checksum calculations.

## R2 - Instruments

Use Instruments supplied with the installed Xcode version.

Recommended instruments:

### Time Profiler
Measures CPU activity and helps identify expensive functions.

### Allocations
Tracks memory allocations and object lifetimes.

### Leaks
Checks for memory leaks.

Time Profiler is the primary instrument for this experiment.

## R3 - Baseline Observation

Before optimization:

1. Build and run the application.
2. Open the Performance Lab screen.
3. Run the Baseline benchmark.
4. Record the elapsed time.
5. Open Instruments and profile the same baseline workload.

Record actual observations in the results table.

No performance measurement is assumed in advance.

## R4 - Identified Issue

The baseline implementation repeatedly calls:

record.title.lowercased()

This creates repeated string-processing work during every
search iteration.

The same record titles are normalized repeatedly even
though they do not change.

## R5 - Targeted Improvement

The optimized implementation precomputes lowercase titles
once before the timed search loop.

It then reuses the normalized values for each iteration.

The change targets repeated string conversion.

Run the same workload again and record the new measurement.

## R6 - Test Conditions and Measurement Integrity

Record:
- Mac or simulator/device model.
- iOS simulator runtime or device OS version.
- Xcode version.
- Build configuration.
- Record count.
- Iteration count.
- Search query.
- Baseline time.
- Optimized time.
- Instruments observations.

Use the same simulator or device and build configuration
for both runs.

Run each measurement several times after a warm-up.
Compare median measurements rather than relying on one run.

Do not claim a performance improvement unless measurements
support it.

The application benchmark is a local elapsed-time measurement.
It is not a substitute for Instruments profiling.

## How to Use Instruments

1. Open Lab11.xcodeproj in Xcode.
2. Select the Lab11 scheme.
3. Choose Product > Profile.
4. Select Time Profiler.
5. Start recording.
6. Run the baseline workload.
7. Stop recording and inspect CPU activity.
8. Repeat with the optimized workload.
9. Compare the relevant processing activity.

Use Allocations to inspect allocation behaviour if needed.
Use Leaks to investigate possible memory leaks.

The exact Instruments interface may vary with Xcode version.

## Results Table

Fill in actual measurements after profiling.

| Measurement | Baseline | Optimized |
|---|---|---|
| Build configuration | To record | To record |
| Elapsed time | To record | To record |
| Time Profiler observation | To record | To record |
| Allocations observation | To record | To record |

## Conclusion

The experiment investigates repeated lowercase string
conversion during search.

The optimization moves normalization outside the repeated
search loop.

The final conclusion must be based on actual measurements
rather than assumed performance gains.
