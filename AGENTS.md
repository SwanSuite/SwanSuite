# Repository Guidelines

## Project Structure

SwanSuite is an Xcode workspace and an optional Swift 6 umbrella package. The root `Package.swift` re-exports the published libraries available on each supported platform through `import SwanSuite`. Each library can also be installed directly.

- SwanCore provides shared utilities and locks. Sgraphs implements graphs, traversal, and shortest paths.
- LinkedList implements linked lists. Strees provides binary search trees and tries. LinkedListIndex uses their published SwiftPM releases for key and prefix indexes.
- Swaccess handles media permissions. Swicture provides photo selection and camera capture on iOS. Sweech transcribes microphone audio on iOS and macOS. Swicture and Sweech depend on Swaccess.
- Sweecrets wraps Apple Keychain. Swuite provides UIKit extensions for iOS and tvOS.

Each library has its own `Package.swift`. Sources live in `Sources/`, except Sweecrets, which uses `Source/`. Tests live in `Tests/` where present. Demo apps, assets, and integration tests live under the relevant package’s `Demo/` directory. Keep English and Russian README changes in sync. SwanCore and Swuite also have paired guides under `Documentation/en/` and `Documentation/ru/`.

## Scope Changes

Ask the user and wait for explicit approval before starting work that expands the agreed scope. This includes editing a sibling package or changing its public API to support the requested change. Explain why the additional work is needed and what it would affect. Continue any work already in scope that can proceed independently.

## Build and Development

Run these commands from the workspace root with a Swift 6 toolchain.

- `swift build --package-path Strees` builds one package. Substitute the package you changed.
- `swift test --package-path LinkedListIndex` tests the index with its published LinkedList and Strees dependencies.
- `swift test --package-path LinkedList --filter ListInsertionTests` runs a focused test suite.
- Run `python3 Benchmark/benchmark.py -n 5` from `LinkedList/` to repeat the Release benchmarks.

Open `SwanSuite.xcworkspace` for workspace development and select the package scheme you need. For the Swicture, Sweecrets, and Swuite demos, open the Xcode project under the package’s `Demo/` directory and follow its README for simulator setup or signing. Run Swicture tests on an iOS simulator. For changes to the umbrella package, build a client using `import SwanSuite` on macOS and the iOS, tvOS, and watchOS simulators.

## Coding Style and Tests

Use four spaces, UpperCamelCase for types, and lowerCamelCase for methods and properties. Follow adjacent files for layout and use `///` comments to document public contracts, locking, and complexity. Use *element* for lists and *node* for trees.

When a Swift file has a header comment, keep it at the very top of the file, before imports and conditional compilation directives.

Within each type or extension, place public methods first, followed by internal methods, then private and fileprivate methods.

Package tests use Swift Testing with `@Test`, `#expect`, and descriptive behavior names such as `releasingAnIndexLeavesTheOtherIndexesActive`. Swicture demo UI and integration tests use XCTest. Cover changed behavior and pertinent edge cases. Run the affected package’s tests and dependent suites when changing a shared API.

## Commits and Pull Requests

Check Git status in each repository you touch. The workspace root tracks the umbrella package and workspace files. Each library checkout has its own Git history. Use `/opt/homebrew/bin/gh` for GitHub operations. Use short imperative commit subjects such as `Add opt-in constant-time list insertion`. In pull requests, summarize behavior and compatibility changes, link related issues, and list the tests run. Include screenshots for visible demo changes.

## Publishing

Publish the umbrella package on GitHub and keep it out of Swift Package Index. Submit individual libraries to the index through its GitHub issue forms when requested. Use prefilled browser links so the forms apply the labels required by the index workflow.

For retired repositories, leave the English and Russian migration READMEs on the default branch and preserve published tags and releases.
