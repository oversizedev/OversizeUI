# ``OversizeUI/SegmentedControl``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

Selects one of a few options. Works like the native `Picker`: every segment has a `tag`.

## Basic Usage

```swift
enum Period: Hashable { case day, week }

@State private var period = Period.day

SegmentedControl(selection: $period) {
    Text("Day").tag(Period.day)
    Text("Week").tag(Period.week)
}
```

Pass a collection when segments are built from data. Tags are set for you, so the
values must be unique, as in the native `Picker`:

```swift
@State private var selection = "List"

SegmentedControl(["List", "Grid", "Card"], selection: $selection) { option in
    Text(option)
}
```

No segment is highlighted when the selection matches none of the tags.

## Label and Message

```swift
@State private var priority: Int?

SegmentedControl("Priority", selection: $priority, message: .error("Choose a priority")) {
    Text("Low").tag(0)
    Text("High").tag(1)
}
```

## Appearance

Three independent modifiers describe the look. Any combination is valid.

| Modifier | Values |
|---|---|
| `segmentedControlStyle(_:)` | `.filled` (default), `.plain`, `.island` |
| `segmentedControlSelection(_:)` | `.raised` (default), `.gray`, `.accent` |
| `segmentedControlLayout(_:)` | `.fill` (default), `.leading`, `.scroll` |

```swift
@State private var selection = 0

SegmentedControl([0, 1, 2], selection: $selection) { option in
    Text("Tab \(option)")
}
.segmentedControlStyle(.island)
.segmentedControlSelection(.accent)
.segmentedControlLayout(.scroll)
.controlRadius(.large)
```

## Migrating from SegmentedPickerSelector

| Before | After |
|---|---|
| `SegmentedPickerSelector(items, selection:) { item, _ in }` | `SegmentedControl(items, selection:) { item in }` |
| `.default` | no modifiers |
| `.island(selected: .graySurface)` | `.segmentedControlStyle(.island)` and `.segmentedControlSelection(.gray)` |
| `.onlySelection(selected: .accentSurface)` | `.segmentedControlStyle(.plain)` and `.segmentedControlSelection(.accent)` |
| `...Leading`, `...Scroll` | add `.segmentedControlLayout(.leading)` or `.segmentedControlLayout(.scroll)` |

The `SegmentedControlStyle` protocol and its concrete style types are removed; the name now belongs to
the enum above.

## See Also

- ``Select``
- ``GridSelect``
