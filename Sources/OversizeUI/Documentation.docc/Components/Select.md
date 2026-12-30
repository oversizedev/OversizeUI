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

## Style

`selectStyle(_:)` takes `.default`, `.section` or `.wheel` (not on macOS).
`multiSelectStyle(_:)` takes `.default` or `.section`.

```swift
@State private var size = "M"

Select("Size", ["S", "M", "L"], selection: $size) { item, _ in
    Text(item)
} selectionView: { selected in
    Text(selected)
}
.selectStyle(.section)
```

## Pickers Without a Field

``SelectPicker`` and ``MultiSelectPicker`` are the lists themselves, for your own navigation or
sheet. ``SelectPicker`` requires `Hashable` elements.

```swift
@State private var size = "M"

SelectPicker("Size", ["S", "M", "L"], selection: $size) { item, _ in
    Text(item)
}
```

## See Also

- ``GridSelect``
- <doc:SegmentedControl>
