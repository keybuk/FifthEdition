# FifthEdition
![Build Status](https://img.shields.io/github/actions/workflow/status/keybuk/FifthEdition/swift.yml)
[![5etools](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2Fkeybuk%2FFifthEdition%2Fbadges%2F5etools.json)](https://github.com/keybuk/FifthEdition/actions/workflows/swift.yml)

Swift support for 5etools schema

## Adding FifthEdition as a Dependency

### Xcode

In Xcode, add FifthEdition with: `File` → `Add Package Dependencies…` and input the package URL:

https://github.com/keybuk/FifthEdition

### SwiftPM

To use the `FifthEdition` library in a SwiftPM project,
add the following line to the dependencies in your `Package.swift` file:

```swift
.package(url: "https://github.com/keybuk/FifthEdition", from: "0.0.0"),
```

Include `"FifthEdition"` as a dependency for your executable target:

```swift
.target(name: "<target>", dependencies: [
    "FifthEdition",
]),
```

### Usage

Add `import FifthEdition` to your source code.

## Sample App

`Sample/FifthEditionApp.xcodeproj` is a SwiftUI app that browses the creatures and spells of a
[5etools-src](https://github.com/5etools-mirror-3/5etools-src) checkout using `FifthEditionUI`. Open the project in Xcode,
run it, and open the checkout's directory.

## Documentation

[API Documentation](https://keybuk.github.io/FifthEdition/documentation/fifthedition/).
