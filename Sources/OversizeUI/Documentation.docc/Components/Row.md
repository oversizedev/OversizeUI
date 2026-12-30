# ``OversizeUI/Row``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A title with an optional subtitle, leading and trailing content and an action.

## Basic Usage

```swift
@State private var isDarkMode = false

VStack {
    Row("Settings")

    Row("Notifications", subtitle: "Manage alerts", leading: {
        Icon(Image.Base.notification)
    })

    Row("Dark Mode", trailing: {
        Toggle("", isOn: $isDarkMode)
            .labelsHidden()
    })

    Row("Account", action: { openAccount() })
        .navigatable()
}
```

A single trailing closure is the leading slot. Name `trailing:` explicitly.

## Leading Size

An ``Icon`` keeps its icon size. An `Image` is a picture: it is scaled to 24 pt, or to 48 pt when the
row has a subtitle (20 and 40 pt on macOS). Set the size explicitly to get the same result for both:

```swift
Row("Calendar", subtitle: "Sync events") {
    Icon(Image.Base.calendar)
}
.rowLeadingSize(32)
```

> Important: Use ``Icon`` for icons. A bare `Image.Base.calendar` in a row with a subtitle grows to 48 pt.

## Modifiers

These are methods of ``Row``, so call them before environment modifiers.

```swift
Row("Pro feature", leading: {
    Icon(Image.Base.heart)
})
.premium()
.rowClearButton { dismiss() }
.navigatable()
```

## In a List

``ListRow`` is the `List` counterpart and ``ListButton`` an action row:

```swift
List {
    ListRow("Calendar", subtitle: "Sync events", leading: {
        Image.Base.calendar.icon()
    })

    ListButton("Sign out", role: .destructive) { dismiss() }
}
```

## Label Styles

A native `Label` can be drawn as a row with `labelStyle(.row)`:

```swift
Label {
    Text("Settings")
} icon: {
    Image.Base.setting
}
.labelStyle(.row("General"))
```

## See Also

- ``Layout``
- ``ListLayout``
