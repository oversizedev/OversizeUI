# Best Practices

Recommendations for building screens with OversizeUI.

## Screens

Use ``Layout`` for screens made of sections and ``ListLayout`` when the screen is a list that needs
swipe actions or selection.

## Actions

Use one primary button per screen, and `secondary`, `tertiary` or `quaternary` for the rest.

```swift
VStack(spacing: .xxSmall) {
    Button("Save") { save() }
        .buttonStyle(.primary)
        .accent()

    Button("Cancel") { dismiss() }
        .buttonStyle(.tertiary)
}
.controlSize(.large)
```

## Tokens

Prefer tokens to literal values:

```swift
Text("Card")
    .padding(.small)
    .foregroundStyle(Color.onSurfacePrimary)
    .background(Color.surfaceSecondary)
```

## Deprecated API

Do not build on types from the `Deprecated` folder, such as `SectionView` or `PageView`. See the
migration table in the README.

## See Also

- <doc:Accessibility>
- ``Layout``
