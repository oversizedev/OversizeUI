# ``OversizeUI/ColorSelector``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A color palette picker. Not available on tvOS and watchOS.

## Basic Usage

```swift
@State private var color = Color.blue

ColorSelector(selection: $color)
```

## Styles

```swift
@State private var color = Color.blue

VStack {
    ColorSelector(selection: $color, colors: [.blue, .purple, .pink])
        .colorSelectorStyle(HorizontalColorSelectorStyle())

    ColorSelector(selection: $color)
        .colorSelectorStyle(GridColorSelectorStyle())
}
```

## See Also

- <doc:Colors>
