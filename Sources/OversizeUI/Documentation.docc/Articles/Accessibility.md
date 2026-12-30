# Accessibility

What the components give you and what stays your responsibility.

## Overview

Components are built on SwiftUI controls, and text styles are based on `Font.TextStyle`, so
VoiceOver and Dynamic Type behave as in any SwiftUI app. Contrast has not been audited against a
standard; check your own combinations.

## Label Icon-Only Controls

```swift
Button {
    refresh()
} label: {
    Icon(Image.Base.arrowDown)
}
.buttonStyle(.iconTertiary)
.accessibilityLabel("Download")
```

## Group Related Content

```swift
Surface {
    VStack(alignment: .leading) {
        Text("Storage").headline()
        Text("12 GB free").body()
    }
}
.accessibilityElement(children: .combine)
```

## Checklist

- Test with VoiceOver and the largest Dynamic Type sizes.
- Do not rely on color alone to convey state.
- Keep touch targets at least 44×44 points.
- Check light and dark appearance.
