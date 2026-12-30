# SwanSuite

![SwanSuite logo](SwanSuite.png)

[![Русский](https://img.shields.io/badge/Language-%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-52B1F4.svg)](README.ru.md)

SwanSuite is an Xcode workspace and an optional Swift package that brings the libraries below into one import. You can also add any library directly from its own repository.

## Installation

In Xcode, add `https://github.com/SwanSuite/SwanSuite` as a package dependency and select the `SwanSuite` product. In SwiftPM, add the dependency below and link `.product(name: "SwanSuite", package: "SwanSuite")` to your target.

```swift
.package(url: "https://github.com/SwanSuite/SwanSuite", from: "2.0.0")
```

Use `import SwanSuite` in your source files.

## Platform support

SwanSuite requires Swift 6. The shared modules are SwanCore, Sgraphs, LinkedList, LinkedListIndex, Strees, and Sweecrets.

| Platform | Minimum version | Additional modules |
| --- | ---: | --- |
| macOS | 14 | Swaccess, Sweech |
| iOS | 17 | Swaccess, Swicture, Sweech, Swuite |
| tvOS | 17 | Swaccess, Swuite |
| watchOS | 9 | — |

## Upgrading from 1.0.0

Update the package requirement to 2.0.0 and keep `import SwanSuite`. If you also use direct imports or qualify types with module names, update them to the new names.

| Previous module | Current module |
| --- | --- |
| SwanGraph | Sgraphs |
| SwanList | LinkedList |
| SwanListIndex | LinkedListIndex |
| SwanTree | Strees |
| SwanKeychain | Sweecrets |
| SwanUIKit | Swuite |
| SwanDevice | Swaccess, Swicture, Sweech |

## Packages and documentation

### SwanCore

[README](https://github.com/SwanSuite/SwanCore/blob/main/README.md)

- Empty values and fallbacks with `Emptiable` and `Blankable`, dictionary transformations, Codable helpers, JSON key mapping, and string case conversion. [Empty values](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Emptiable.md) · [Dictionaries](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/DictionaryRawRepresentable.md) · [Coding](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Coding.md)
- File storage and `UserDefaults`, exclusive and read-write locks, `Cache` with eviction callbacks, and weak references and collections. [Storage](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Storage.md) · [Locks](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Locking.md) · [Cache](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Cache.md) · [Weak collections](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/WeakCollections.md)
- Validation of email addresses, phone numbers, and URLs. Localization, bundle metadata, and version comparison, formatting, and parsing. [Validation](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/DataValidation.md) · [Localization](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Localization.md) · [Bundle metadata](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/BundleMetadata.md) · [Versions](https://github.com/SwanSuite/SwanCore/blob/main/Documentation/en/Version.md)

### Swaccess

Request media permissions and open system settings for the camera, microphone, photo library, and speech recognition. [README](https://github.com/SwanSuite/Swaccess/blob/main/README.md)

### Swicture

Select photos or capture an image from the camera on iOS. [README](https://github.com/SwanSuite/Swicture/blob/main/README.md)

### Sweech

Record and transcribe microphone audio on iOS and macOS. [README](https://github.com/SwanSuite/Sweech/blob/main/README.md)

### Sgraphs

[README](https://github.com/SwanSuite/Sgraphs/blob/main/README.md)

- Directed and undirected graphs with or without edge weights. Manage nodes and edges, query neighbors, traverse breadth-first or depth-first, and find shortest paths by edge count or total weight. [Unweighted paths](https://github.com/SwanSuite/Sgraphs/blob/main/README.md#unweighted-route) · [Traversal](https://github.com/SwanSuite/Sgraphs/blob/main/README.md#traversal) · [Weighted paths](https://github.com/SwanSuite/Sgraphs/blob/main/README.md#shortest-weighted-route)

### Sweecrets

[README](https://github.com/SwanSuite/Sweecrets/blob/main/README.md)

- Asynchronous Keychain services for passwords, raw bytes, JSON values, and SwanCore `Storable` models. Configure item accessibility, Keychain Sharing access groups, and iCloud synchronization where supported. [Usage](https://github.com/SwanSuite/Sweecrets/blob/main/README.md#usage) · [Access and synchronization](https://github.com/SwanSuite/Sweecrets/blob/main/README.md#access-and-synchronization) · [iCloud demo](https://github.com/SwanSuite/Sweecrets/blob/main/Demo/README.md)

### LinkedList

[README](https://github.com/SwanSuite/LinkedList/blob/main/README.md)

- Singly and doubly linked lists, including weakly held elements, for queues, stacks, and deques. Insert and remove at either end or around a known element, use a cursor, traverse under a read lock or with unlocked callbacks, observe mutations, and sort or filter elements. [Overview](https://github.com/SwanSuite/LinkedList/blob/main/README.md#overview) · [Traversal](https://github.com/SwanSuite/LinkedList/blob/main/README.md#traversal-under-a-read-lock) · [Observation](https://github.com/SwanSuite/LinkedList/blob/main/README.md#observing-changes) · [Benchmarks](https://github.com/SwanSuite/LinkedList/blob/main/README.md#benchmarks)

### LinkedListIndex

[README](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.md)

- Add multiple indexes to an existing LinkedList. Look up exact keys, including duplicates, or search string prefixes. Normalize keys for prefix lookup, and keep indexes up to date as elements are inserted, removed, or edited through the list API. [Exact keys](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.md#index-an-existing-list) · [Prefix keys](https://github.com/SwanSuite/LinkedListIndex/blob/main/README.md#search-by-prefix)

### Strees

[README](https://github.com/SwanSuite/Strees/blob/main/README.md)

- Ordered key-value storage in a binary search tree with synchronized updates and in-order traversal. Supports AVL, red-black, and scapegoat balancing, unbalanced trees, and custom strategies. A generic trie supports prefix lookup. [Overview](https://github.com/SwanSuite/Strees/blob/main/README.md#overview) · [Trie](https://github.com/SwanSuite/Strees/blob/main/README.md#prefix-search-with-trie) · [Balancing](https://github.com/SwanSuite/Strees/blob/main/README.md#balancing-strategies) · [Custom strategies](https://github.com/SwanSuite/Strees/blob/main/README.md#custom-strategies)

### Swuite

[README](https://github.com/SwanSuite/Swuite/blob/main/README.md)

- Chained view configuration and Auto Layout, UIAppearance, padding, clipping and selective corner rounding, color helpers, and adaptive shadows with spread.
- Resize images, add backgrounds, cache solid color images, present localized alerts, replace the root view controller, and customize tab transitions. iOS also supports edge swipes between tabs. [Feature guide](https://github.com/SwanSuite/Swuite/blob/main/Documentation/en/Guide.md) · [Demo](https://github.com/SwanSuite/Swuite/blob/main/README.md#demo)

## Workspace development

`SwanSuite.xcworkspace` opens local checkouts of the individual packages. To populate the workspace, run this from its root.

```sh
for package in SwanCore Swaccess Swicture Sweech Sgraphs Sweecrets LinkedList LinkedListIndex Strees Swuite; do
    git clone "https://github.com/SwanSuite/${package}.git"
done
```

Choose the individual package scheme in Xcode. For packages that support macOS, you can also run tests directly, for example `swift test --package-path SwanCore`.
