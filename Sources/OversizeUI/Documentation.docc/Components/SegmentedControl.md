# SegmentedControl

``SegmentedPickerSelector`` selects one of a few options.

## Basic Usage

```swift
@State private var selection = "List"

SegmentedPickerSelector(["List", "Grid", "Card"], selection: $selection) { option, _ in
    Text(option)
}
```

## Styles

| Style | Look |
|---|---|
| ``RectangleSegmentedControlStyle`` | Equal segments on a background |
| ``SelectionOnlySegmentedControlStyle`` | Equal segments, only the selection is filled |
| ``ScrollSegmentedControlStyle`` | Horizontally scrolling |
| ``IslandSegmentedControlStyle`` | Separate surfaces |

```swift
@State private var selection = 0

SegmentedPickerSelector([0, 1, 2], selection: $selection) { option, _ in
    Text("Tab \(option)")
}
.segmentedControlStyle(IslandSegmentedControlStyle())
```

## See Also

- ``Select``
- ``GridSelect``
