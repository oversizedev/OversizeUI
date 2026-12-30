# Architecture

How the library is organised.

## Layers

| Folder | Content |
|---|---|
| `Core` | Design tokens, theme, environment keys, view modifiers |
| `Controls` | Components and their styles |
| `Layouts` | Screen layouts and section views |
| `Status` | Empty, error and success screens |
| `Shapes` | Drawing primitives |
| `Extensions` | SwiftUI conveniences |
| `Deprecated` | Old API kept for compatibility |

## Principles

- **Native first.** Components extend SwiftUI: button styles, label styles, `Section` and `List`.
- **Configuration through the environment.** Modifiers such as `accent()`, `bordered()` or
  `surfaceStyle(_:)` apply to a whole subtree.
- **Tokens over constants.** Spacing comes from ``Space``, shadows from ``Elevation``, colors from
  the semantic palette.
- **One theme.** ``ThemeSettings`` holds the app-wide choices.

```swift
VStack(spacing: .small) {
    Surface {
        Text("First")
    }

    Surface {
        Text("Second")
    }
}
.surfaceStyle(.secondary)
.surfaceElevation(.z1)
```

## See Also

- <doc:Theming>
- <doc:BestPractices>
