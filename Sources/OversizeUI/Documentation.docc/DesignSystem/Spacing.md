# Spacing

The spacing scale shared by paddings, stacks and component sizes.

## Overview

Every ``Space`` case is also available as a `CGFloat` constant, so `.medium` works wherever SwiftUI
expects a length.

| Token | Points |
|---|---|
| `.zero` | 0 |
| `.xxxSmall` | 4 |
| `.xxSmall` | 8 |
| `.xSmall` | 12 |
| `.small` | 16 |
| `.regular` | 20 |
| `.medium` | 24 |
| `.large` | 32 |
| `.xLarge` | 48 |
| `.xxLarge` | 72 |
| `.xxxLarge` | 96 |

## Usage

```swift
VStack(spacing: .small) {
    Text("Title")
    Text("Subtitle")
}
.padding(.medium)
.padding(.top, .xxSmall)
```

`padding(_:)` and `padding(_:_:)` also accept a ``Space`` value directly:

```swift
Text("Token")
    .padding(.horizontal, Space.large)
```

## See Also

- ``Typography``
- <doc:Colors>
- ``Surface``
