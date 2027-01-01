# ``OversizeUI/GridSelect``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A grid with single selection. For multiple selection use ``MultiSelect``.

The selected item is the one equal to `selection`, so the values must be unique.

## Basic Usage

```swift
@State private var selection = "Swift"
let options = ["Swift", "SwiftUI", "Xcode", "iOS"]

GridSelect(options, selection: $selection) { item, _ in
    Text(item)
        .padding()
}
```

## Styles

```swift
@State private var selection = 1

GridSelect([1, 2, 3], selection: $selection) { item, _ in
    Text("\(item)")
        .padding()
} action: {
    save()
}
.gridSelectStyle(SelectionOnlyGridSelectStyle())
```

``IslandGridSelectStyle`` draws every item on its own surface. Both styles expose
`selectionStyle`, `unselectionStyle` and `icon` (`.none`, `.checkbox`, `.radio`).

## See Also

- ``Select``
- ``SegmentedControl``
