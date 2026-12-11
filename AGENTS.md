# Repository Guidelines

## Project Structure

SwanSuite is an Xcode workspace for Swift 6 packages. SwanCore provides shared utilities and locks. SwanList and SwanTree implement collections. SwanListIndex combines them and resolves both from sibling directories. SwanDevice provides media APIs, and SwanKeychain wraps Apple Keychain.

Each package has its own `Package.swift` and `Tests/` directory. Sources live in `Sources/`, except SwanKeychain, which uses `Source/`. Demo apps, assets, and integration tests live under the relevant package’s `Demo/` directory. Keep English and Russian README changes in sync. SwanCore also has paired guides under `Documentation/en/` and `Documentation/ru/`.

## Scope Changes

Ask the user and wait for explicit approval before starting work that expands the agreed scope. This includes editing a sibling package or changing its public API to support the requested change. Explain why the additional work is needed and what it would affect. Continue any work already in scope that can proceed independently.

## Build and Development

Run these commands from the workspace root with a Swift 6 toolchain.

- `swift build --package-path SwanTree` builds one package. Substitute the package you changed.
- `swift test --package-path SwanListIndex` runs tests with the sibling SwanList and SwanTree packages.
- `swift test --package-path SwanList --filter ListInsertionTests` runs a focused test suite.
- Run `python3 Benchmark/benchmark.py -n 5` from `SwanList/` to repeat the Release benchmarks.

Open `SwanSuite.xcworkspace` for workspace development and select the package scheme you need. For the media and Keychain demos, open the Xcode project under that package’s `Demo/` directory and follow its README for simulator setup or signing.

## Coding Style and Tests

Use four spaces, UpperCamelCase for types, and lowerCamelCase for methods and properties. Follow adjacent files for layout and use `///` comments to document public contracts, locking, and complexity. Use *element* for lists and *node* for trees.

When a Swift file has a header comment, keep it at the very top of the file, before imports and conditional compilation directives.

Within each type or extension, place public methods first, followed by internal methods, then private and fileprivate methods.

Package tests use Swift Testing with `@Test`, `#expect`, and descriptive behavior names such as `releasingAnIndexLeavesTheOtherIndexesActive`. SwanDevice demo UI and integration tests use XCTest. Cover changed behavior and pertinent edge cases. Run the affected package’s tests and dependent suites when changing a shared API.

## Commits and Pull Requests

Check Git status from the package directory. The workspace root has no shared Git history. Use short imperative commit subjects such as `Add opt-in constant-time list insertion`. In pull requests, summarize behavior and compatibility changes, link related issues, and list the tests run. Include screenshots for visible demo changes.
