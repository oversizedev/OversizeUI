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
    .buttonStyle(.primary)
    .buttonWidth(.fill)
    .controlSize(.large)
    .accent()
```

`buttonWidth(_:)` takes `.fill` or `.fit` and applies to every button inside the view. Without it a
`.regular` button fills the width and other sizes fit the title.

## Icon and Title

`labelStyle(.button)` sets the spacing and scales ``Icon`` with the control size.

```swift
Button {} label: {
    Label {
        Text("Search")
    } icon: {
        Icon(Image.Base.search)
            .iconColor(.onPrimary)
    }
}
.buttonStyle(.primary)
.labelStyle(.button)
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

> Important: On iOS 26, macOS 26 and later buttons are always Liquid Glass capsules.
> `controlBorderShape(_:)`, `bordered()` and `elevation(_:)` act on earlier systems only.

## Loading

```swift
Button("Saving") {}
    .buttonStyle(.primary)
    .loading(true)
```

A loading button ignores taps.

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
