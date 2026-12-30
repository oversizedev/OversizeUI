# Colors

Semantic colors that adapt to light and dark appearance.

## Overview

Colors are static members of `Color`, backed by the package asset catalogue.

| Group | Colors |
|---|---|
| Accent | `.accent` |
| On primary | `.onPrimary`, `.onPrimarySecondary`, `.onPrimaryTertiary` |
| Background | `.backgroundPrimary`, `.backgroundSecondary`, `.backgroundTertiary` |
| On background | `.onBackgroundPrimary`, `.onBackgroundSecondary`, `.onBackgroundTertiary` |
| Surface | `.surfacePrimary`, `.surfaceSecondary`, `.surfaceTertiary` |
| On surface | `.onSurfacePrimary`, `.onSurfaceSecondary`, `.onSurfaceTertiary` |
| Status | `.error`, `.success`, `.warning`, `.link`, `.border` |

## Usage

```swift
VStack(alignment: .leading) {
    Text("Title")
        .foregroundStyle(Color.onSurfacePrimary)
    Text("Subtitle")
        .foregroundStyle(Color.onSurfaceSecondary)
}
.padding()
.background(Color.surfacePrimary)
```

Most colors also exist as a view modifier that sets the foreground color:

```swift
Text("Saved")
    .success()

Text("Failed")
    .error()
```

Shapes have matching fill modifiers:

```swift
Circle()
    .fillSurfaceSecondary()
    .frame(width: 40, height: 40)
```

## Accent

`Color.accent` is `Color.accentColor`, so change it with your app's `AccentColor` asset. `tint(_:)`
recolors system controls but does not affect `Color.accent`.

## See Also

- <doc:Theming>
- ``Typography``
- <doc:Spacing>
