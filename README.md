# AemiTextUI

Text rendering, canvas, styling, and synchronized scrolling primitives for macOS apps written in Swift 6. Zero third-party dependencies.

## Requirements

- Swift 6.4+ (Swift 6 language mode)
- macOS 15+

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/g-cqd/AemiTextUI.git", branch: "main")
]
```

## Products

| Product | Description |
| --- | --- |
| `AemiTextRendering` | CoreText value-type renderer (`StyledText`, `LayoutConfiguration`, `HeightIndex`, off-main-actor `TextTypesetter`, default Trojan-Source bidi neutralization) |
| `AemiTextCanvas` | Tiled text canvas view components |
| `AemiTextStyling` | AppKit `TextStorageStyler` applying UTF-8 byte-range styles onto `NSTextStorage` |
| `AemiTextScroll` | Monotone cubic `ScrollMap` for synchronized split-pane scrolling |

## Documentation

- [Contributing](CONTRIBUTING.md)
- [Security](SECURITY.md)

## License

[MIT](LICENSE)
