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
