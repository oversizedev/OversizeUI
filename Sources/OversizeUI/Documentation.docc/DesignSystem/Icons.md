# Icons

The bundled icon set and illustrations.

## Overview

Icons are generated from the package asset catalogue by SwiftGen into the `Image.Base` namespace.
Render them with ``Icon``, which applies the design system's size and color.

```swift
HStack {
    Icon(Image.Base.heart)
    Icon(Image.Base.Heart.fill)
    Icon(Image.Base.Eye.slash)
}
```

Browse the whole set on the **Icons** screen of the example app or in
`Sources/OversizeUI/Core/Icons.swift`. ``Icon`` also accepts an SF Symbol name.

## Size and Color

```swift
Icon(Image.Base.setting)
    .iconSize(.small)
    .iconColor(.accent)
```

## In Buttons

An icon-only button needs an accessibility label:

```swift
Button {
    refresh()
} label: {
    Icon(Image.Base.arrowDown)
}
.buttonStyle(.iconSecondary)
.accessibilityLabel("Download")
```

## See Also

- ``Icon``
- <doc:Button>
