# Button

Button styles applied to the native SwiftUI `Button`.

## Semantic Styles

```swift
VStack {
    Button("Primary") {}
        .buttonStyle(.primary)

    Button("Secondary") {}
        .buttonStyle(.secondary)

    Button("Tertiary") {}
        .buttonStyle(.tertiary)

    Button("Quaternary") {}
        .buttonStyle(.quaternary)
}
```

## Size, Accent and Width

```swift
Button("Continue") {}
    .buttonStyle(.primary(infinityWidth: true))
    .controlSize(.large)
    .accent()
```

## Shape, Border, Elevation

```swift
Button("Filter") {}
    .buttonStyle(.secondary)
    .controlBorderShape(.capsule)
    .bordered()
    .elevation(.z2)
```

## Loading

```swift
Button("Saving") {}
    .buttonStyle(.primary)
    .loading(true)
```

## Destructive Role

```swift
Button("Delete", role: .destructive) {}
    .buttonStyle(.primary)
```

## Icon Buttons

``IconButtonStyle`` comes in four variants: `.iconPrimary`, `.iconSecondary`, `.iconTertiary` and
`.iconQuaternary`.

```swift
Button {
    refresh()
} label: {
    Icon(Image.Base.arrowDown)
}
.buttonStyle(.iconSecondary)
.accessibilityLabel("Download")
```

## Other Styles

| Style | Use for |
|---|---|
| `.row` | A tappable row |
| `.field` | A button that looks like a text field |
| `.scale` | Press animation without decoration |
| `.dotted` | A dashed "add new" button |

```swift
VStack {
    Button("Add item") {}
        .buttonStyle(.dotted)

    Button("Choose date") {}
        .buttonStyle(.field)
}
```

## Toolbar

```swift
Button("Done") {}
    .buttonStyle(.toolbarPrimary)
```

## See Also

- ``Icon``
- <doc:Theming>
