# Theming

Configure borders, radius, fonts and appearance for the whole app.

## Overview

``ThemeSettings`` is an `ObservableObject` that stores its values with `@AppStorage`. Components read
it from the `theme` environment value.

## Install a Theme

```swift
@main
struct MyApp: App {
    @StateObject private var theme = ThemeSettings()

    var body: some Scene {
        WindowGroup {
            Text("Hello")
                .theme(theme)
                .preferredColorScheme(theme.appearance.colorScheme)
        }
    }
}
```

Keep a single instance at app scope. Reading `@Environment(\.theme)` in the `App` would resolve the
default instance instead of the one you install.

## Settings

| Property | Effect | iOS default | macOS default |
|---|---|---|---|
| `appearance` | `.system`, `.light`, `.dark`; apply it with `preferredColorScheme` | `.system` | `.system` |
| `fontTitle`, `fontParagraph`, `fontOverline` | ``FontDesignType`` of the text styles | `.default` | `.default` |
| `borderButtons` | Button borders | off | off |
| `borderSurface` | ``Surface`` borders | off | on |
| `borderTextFields` | Text field borders | off | on |
| `borderControls` | Control borders | off | on |
| `borderSize` | Border width | 0.5 | 1 |
| `radius` | Default button corner radius | 8 | 4 |

`fontButton` and `borderApp` are stored for apps to read; the library does not apply them itself.
The same is true of `accentColor` (iOS only): to change the accent, set the `AccentColor` asset in
your app. `tint(_:)` recolors system controls, not the parts of OversizeUI that draw with
`Color.accent`.

## Change a Setting

```swift
struct BorderSettings: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Button("Show borders") {
            theme.borderSurface = true
            theme.borderSize = 1
        }
    }
}
```

## Per-View Overrides

Environment modifiers override the theme for one subtree:

```swift
VStack {
    Button("Bordered") {}
        .buttonStyle(.tertiary)
        .bordered()

    Button("Capsule") {}
        .buttonStyle(.secondary)
        .controlBorderShape(.capsule)

    Surface {
        Text("Rounded")
    }
    .surfaceRadius(.small)
}
```

## See Also

- <doc:Colors>
- ``Typography``
