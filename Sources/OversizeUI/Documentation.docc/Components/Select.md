# ``OversizeUI/Select``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

Single and multiple selection from a list presented in a sheet.

## Select

The first closure draws an option label, `selectionView` draws the current value in the field. The
radio button or checkbox next to each option is added by the component.

```swift
@State private var country = "Canada"
let countries = ["Canada", "United Kingdom", "United States"]

Select("Country", countries, selection: $country) { item, _ in
    Text(item)
} selectionView: { selected in
    Text(selected)
}
```

## MultiSelect

```swift
@State private var tags: [String] = []
let options = ["Swift", "SwiftUI", "Xcode"]

MultiSelect("Tags", options, selection: $tags) { item, _ in
    Text(item)
} selectionView: { selected in
    Text(selected.joined(separator: ", "))
}
```

Both fields take `message:` and follow `fieldLabelPosition(_:)`, like ``InputField``.

## Pickers Without a Field

``SelectPicker`` and ``MultiSelectPicker`` are the lists themselves, for your own navigation or
sheet. ``SelectPicker`` requires `Hashable` elements.

`selectStyle(_:)` takes `.default`, `.section` or `.wheel` (not on macOS).
`multiSelectStyle(_:)` takes `.default` or `.section`. Only the pickers read these styles; the
``Select`` and ``MultiSelect`` fields ignore them.

```swift
@State private var size = "M"

SelectPicker("Size", ["S", "M", "L"], selection: $size) { item, _ in
    Text(item)
}
```

Both pickers show a close button, which suits a sheet. When you push a picker onto a
`NavigationStack`, hide it, because the back button already closes the screen:

```swift
NavigationLink("Size") {
    SelectPicker("Size", ["S", "M", "L"], selection: $size) { item, _ in
        Text(item)
    }
    .selectPickerCloseButton(.hidden)
}
```

## See Also

- ``GridSelect``
- ``SegmentedControl``
