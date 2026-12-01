# Lab 5D: Concurrency Safety

## R1: Unsafe Counter
UnsafeCounter contains a mutable integer shared by concurrent operations.
Multiple workers increment the same property without synchronization.
This is a data race and the result is not guaranteed to equal 100000.

## R2: Actor Solution
SafeCounter is an actor.
Its internal value can only be accessed through actor-isolated methods.
Actor isolation serializes access and prevents concurrent unsynchronized mutation.
The expected result is exactly 100000.

## R3: Sendable
Sendable means a value can safely cross concurrency boundaries.

Examples:
- Value types containing Sendable properties are often Sendable.
- Actors are safe to share across concurrency boundaries.
- A mutable class is not automatically Sendable.
- Do not share mutable non-Sendable objects between concurrent tasks.

The unsafe counter is intentionally used only to demonstrate the data race.
The safe implementation uses an actor.

## R4: Compiler Warnings
Strict concurrency checking is enabled using:
SWIFT_STRICT_CONCURRENCY = complete

The unsafe demonstration may produce a concurrency warning because a
non-Sendable mutable object is captured by concurrent work.

This warning is intentional for R1. The production-safe implementation
uses SafeCounter, an actor.

No warning should be ignored in production code. Resolve unsafe sharing
by using actor isolation, locks, or another suitable synchronization method.
