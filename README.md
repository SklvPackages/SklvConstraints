# SklvConstraints

[![Swift 6.3](https://img.shields.io/badge/Swift-6.3-orange.svg)](https://swift.org)
[![Platforms](https://img.shields.io/badge/Platforms-iOS_15.0+-blue.svg)](https://developer.apple.com/ios/)
[![License](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

A lightweight, fluent-style UIKit extension library for declarative Auto Layout. `SklvConstraints` eliminates boilerplate when building UIs programmatically, enabling you to chain constraints while ensuring strict directionality and crash prevention.

## Features

- ⛓ **Fluent API:** Chain constraint setup methods directly on `UIView` for clean, readable layout code.
- 🛡 **Safe by Design:** Automatically wraps constant values in `abs()` to prevent runtime crashes from negative dimensions and enforces predictable, positive offset directionality.
- 🎛 **Fine-Grained Control:** Easily create `.min`, `.max`, or exact dimensional constraints, and manage aspect ratios or relative view constraints in a single call.
- 🚀 **Concurrency Ready:** Built with Swift 6 Strict Concurrency. Everything operates safely under `@MainActor`.
- 💡 **Clean Activation:** Semantic `.on()` and `.off()` methods on `NSLayoutConstraint` for intuitive state toggling.

## Requirements

- **iOS** 15.0+
- **Xcode** 26.0+
- **Swift** 6.3+

## Installation

### Swift Package Manager

1. Inside Xcode, navigate to **File > Add Package Dependencies...**
2. Enter the repository URL: `https://github.com/SklvPackages/SklvConstraints.git`
3. Define the dependency rules to **Up to Next Major** starting with `1.0.0`.

## Usage

### 1. Basic Chaining (Fluent API)
Create and activate multiple constraints in a single, readable chain by calling methods that return the `UIView` itself.

```swift
import SklvConstraints

let childView = UIView()
parentView.addSubview(childView)

// Chain constraints effortlessly
childView
    .centerX(toCenterOf: parentView)
    .centerY(toCenterOf: parentView)
    .width(200)
    .height(200)
```

### 2. Constraints with Safe Areas and Offsets
You can easily anchor to a view's `safeAreaLayoutGuide`. The library automatically applies `abs()` to your constants, ensuring that offsets always push in the correct, predictable direction (e.g., rightward for `centerX`, downward for `centerY`).

```swift
childView
    .safeCenterX(20, toCenterOf: parentView) // Positively offset by 20 points right from safe center
    .safeCenterY(40, toCenterOf: parentView) // Positively offset by 40 points down from safe center
```

### 3. Min, Max, and Priorities
Easily apply limit constraints (`lessThanOrEqualTo`, `greaterThanOrEqualTo`) and specify `UILayoutPriority` inline.

```swift
childView
    .width(min: 100)
    .width(max: 300, priority: .defaultHigh)
    .height(min: 50)
```

### 4. Relative Sizing & Aspect Ratios
Constrain dimensions relative to other views, or lock a view's aspect ratio using clean multipliers.

```swift
// Make childView half the width of parentView
childView.width(equalWidthTo: parentView, multiplier: 0.5)

// Lock height to width at a 2:1 ratio (Height is 2x the Width)
childView.heightToWidth(aspectRatio: 2.0)
```

### 5. Managing Constraint State
If you need to keep a reference to a constraint for animations or state changes, use the `Anchor` variants. Then, use the semantic `.on()` and `.off()` extensions to toggle them safely.

```swift
// The 'Anchor' suffix returns the activated NSLayoutConstraint instead of the UIView
let dynamicHeight = childView.heightAnchor(100)

// Deactivate semantic wrapper
dynamicHeight.off() 

// Reactivate semantic wrapper (safely checks for nil items)
dynamicHeight.on()
```

## License

`SklvConstraints` is released under the MIT license. See [LICENSE](LICENSE) for details.
