# SwanSuite

![SwanSuite logo](SwanSuite.png)

SwanSuite is a set of Swift libraries that includes SwanCore, SwanDevice, SwanGraph, SwanKeychain, SwanList, SwanListIndex, SwanTree, and SwanUIKit. Add the `SwanSuite` product to a target and use `import SwanSuite` to access the libraries available on your platform.

[![Swift 6](https://img.shields.io/badge/Swift-6-F49124.svg)](https://www.swift.org/)
[![Swift Package Manager](https://img.shields.io/badge/Swift_Package_Manager-compatible-52B1F4.svg)](https://www.swift.org/documentation/package-manager/)
[![Platforms](https://img.shields.io/badge/platforms-macOS_%7C_iOS_%7C_tvOS_%7C_watchOS-52B1F4.svg)](#requirements)
![Repository Size](https://img.shields.io/github/repo-size/SwanSuite/SwanSuite?color=lightgray)
[![GitHub release](https://img.shields.io/github/v/release/SwanSuite/SwanSuite?color=52B1F4)](https://github.com/SwanSuite/SwanSuite/releases)
[![Русский](https://img.shields.io/badge/Language-%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-52B1F4.svg)](README.ru.md)

## Requirements

Swift 6.0 or later.

| Platform | Minimum version | Modules in addition to the shared set |
| --- | ---: | --- |
| iOS | 17 | SwanDevice, SwanUIKit |
| macOS | 14 | SwanDevice |
| tvOS | 17 | SwanDevice, SwanUIKit |
| watchOS | 9 | — |

The shared set includes SwanCore, SwanGraph, SwanKeychain, SwanList, SwanListIndex, and SwanTree. Each module’s own availability rules still apply. Add a library directly when you only need that module or its lower deployment targets.

## Installation

Add the package dependency and select the library product in your target.

```swift
dependencies: [
    .package(url: "https://github.com/SwanSuite/SwanSuite", from: "1.0.0")
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [.product(name: "SwanSuite", package: "SwanSuite")]
    )
]
```

In Xcode, add `https://github.com/SwanSuite/SwanSuite` as a package dependency and select the `SwanSuite` product. For a local checkout, use `.package(path: "../SwanSuite")` instead.

## Usage

```swift
import SwanSuite

var routes = Graph<String>(direction: .undirected)
routes.addEdge(from: "Oslo", to: "Stockholm")
let version = CanonicalVersion(major: 1, minor: 2, patch: 0)
```

## Packages and documentation

### SwanCore

[README](https://github.com/SwanSuite/SwanCore/blob/main/README.md)

- Empty values and fallbacks with `Emptiable` and `Blankable`, dictionary transformations, Codable helpers, JSON key mapping, and string case conversion. [Empty values](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Emptiable.md) · [Dictionaries](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/DictionaryRawRepresentable.md) · [Coding](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Coding.md)
- File storage and `UserDefaults`, exclusive and read-write locks, `Cache` with eviction callbacks, and weak references and collections. [Storage](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Storage.md) · [Locks](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Locking.md) · [Cache](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Cache.md) · [Weak collections](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/WeakCollections.md)
- Validation of email addresses, phone numbers, and URLs. Localization, bundle metadata, and version comparison, formatting, and parsing. [Validation](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/DataValidation.md) · [Localization](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Localization.md) · [Bundle metadata](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/BundleMetadata.md) · [Versions](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Version.md)

### SwanDevice

[README](https://github.com/SwanSuite/SwanDevice/blob/main/README.md)

- Photo library, camera, microphone, and speech recognition permissions. Access to privacy settings on macOS. [Permissions](https://github.com/SwanSuite/SwanDevice/blob/main/README.md#permissions)
- Image picking from the library or camera on iOS, with single and multiple selection as supported by the selected source. Microphone recording and speech transcription on iOS and macOS. [Image picker](https://github.com/SwanSuite/SwanDevice/blob/main/README.md#image-selection-on-ios) · [Demo](https://github.com/SwanSuite/SwanDevice/blob/main/README.md#imagepicker-demo) · [Speech recognition](https://github.com/SwanSuite/SwanDevice/blob/main/README.md#speech-recognition-on-ios-and-macos)

### SwanGraph

[README](https://github.com/SwanSuite/SwanGraph/blob/main/README.md)

- Directed and undirected graphs with or without edge weights. Manage nodes and edges, query neighbors, traverse breadth-first or depth-first, and find shortest paths by edge count or total weight. [Unweighted paths](https://github.com/SwanSuite/SwanGraph/blob/main/README.md#unweighted-route) · [Traversal](https://github.com/SwanSuite/SwanGraph/blob/main/README.md#traversal) · [Weighted paths](https://github.com/SwanSuite/SwanGraph/blob/main/README.md#shortest-weighted-route)

### SwanKeychain

[README](https://github.com/SwanSuite/SwanKeychain/blob/main/README.md)

- Asynchronous Keychain services for passwords, raw bytes, JSON values, and SwanCore `Storable` models. Configure item accessibility, Keychain Sharing access groups, and iCloud synchronization where supported. [Usage](https://github.com/SwanSuite/SwanKeychain/blob/main/README.md#usage) · [Access and synchronization](https://github.com/SwanSuite/SwanKeychain/blob/main/README.md#access-and-synchronization) · [iCloud demo](https://github.com/SwanSuite/SwanKeychain/blob/main/Demo/README.md)

### SwanList

[README](https://github.com/SwanSuite/SwanList/blob/main/README.md)

- Singly and doubly linked lists, including weakly held elements, for queues, stacks, and deques. Insert and remove at either end or around a known element, use a cursor, traverse under a read lock or with unlocked callbacks, observe mutations, and sort or filter elements. [Overview](https://github.com/SwanSuite/SwanList/blob/main/README.md#overview) · [Traversal](https://github.com/SwanSuite/SwanList/blob/main/README.md#traversal-under-a-read-lock) · [Observation](https://github.com/SwanSuite/SwanList/blob/main/README.md#observing-changes) · [Benchmarks](https://github.com/SwanSuite/SwanList/blob/main/README.md#benchmarks)

### SwanListIndex

[README](https://github.com/SwanSuite/SwanListIndex/blob/main/README.md)

- Add multiple indexes to an existing SwanList. Look up exact keys, including duplicates, or search string prefixes. Normalize keys for prefix lookup, and keep indexes up to date as elements are inserted, removed, or edited through the list API. [Exact keys](https://github.com/SwanSuite/SwanListIndex/blob/main/README.md#index-an-existing-list) · [Prefix keys](https://github.com/SwanSuite/SwanListIndex/blob/main/README.md#search-by-prefix)

### SwanTree

[README](https://github.com/SwanSuite/SwanTree/blob/main/README.md)

- Ordered key-value storage in a binary search tree with synchronized updates and in-order traversal. Supports AVL, red-black, and scapegoat balancing, unbalanced trees, and custom strategies. A generic trie supports prefix lookup. [Overview](https://github.com/SwanSuite/SwanTree/blob/main/README.md#overview) · [Trie](https://github.com/SwanSuite/SwanTree/blob/main/README.md#prefix-search-with-trie) · [Balancing](https://github.com/SwanSuite/SwanTree/blob/main/README.md#balancing-strategies) · [Custom strategies](https://github.com/SwanSuite/SwanTree/blob/main/README.md#custom-strategies)

### SwanUIKit

[README](https://github.com/SwanSuite/SwanUIKit/blob/main/README.md)

- Chained view configuration and Auto Layout, UIAppearance, padding, clipping and selective corner rounding, color helpers, and adaptive shadows with spread.
- Resize images, add backgrounds, cache solid color images, present localized alerts, replace the root view controller, and customize tab transitions. iOS also supports edge swipes between tabs. [Feature guide](https://github.com/SwanSuite/SwanUIKit/blob/main/Documentation/en/Guide.md) · [Demo](https://github.com/SwanSuite/SwanUIKit/blob/main/README.md#demo)

## Workspace development

`SwanSuite.xcworkspace` opens local checkouts of the individual packages. To populate the workspace, run this from its root.

```sh
for package in SwanCore SwanDevice SwanGraph SwanKeychain SwanList SwanListIndex SwanTree SwanUIKit; do
    git clone "https://github.com/SwanSuite/${package}.git"
done
```

Choose the individual package scheme in Xcode. For packages that support macOS, you can also run tests directly, for example `swift test --package-path SwanCore`.
