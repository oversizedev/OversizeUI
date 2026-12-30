# Elements

Small building blocks: badges, separators, text blocks, images and stacks.

## Badge and Premium Label

```swift
HStack {
    Badge(color: .success) {
        Text("New")
    }

    PremiumLabel()
}
```

## Separator and Text Box

```swift
VStack {
    TextBox(title: "Title", subtitle: "Subtitle")
        .textBoxSize(.medium)

    Separator()
}
```

## Page Indicator

```swift
PageIndexView(1, maxIndex: 3)
```

## Cached Image

```swift
CachedAsyncImage(url: URL(string: "https://example.com/photo.jpg")) { image in
    image.resizable()
} placeholder: {
    ProgressView()
}
```

## Stacks

``LeadingVStack``, ``CenterVStack`` and ``TrailingVStack`` fill the width and align their content.
Each has a lazy variant.

```swift
LeadingVStack(spacing: .xxSmall) {
    Text("First")
    Text("Second")
}
```

## Scroll Offset

```swift
ScrollViewWithOffsetTracking(onScroll: { offset in print(offset.y) }) {
    Text("Content")
}
```

## See Also

- ``Surface``
