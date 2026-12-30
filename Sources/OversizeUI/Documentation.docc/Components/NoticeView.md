# ``OversizeUI/NoticeView``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A banner with a title, optional image, actions and a close button.

## Basic Usage

```swift
NoticeView("Update available", subtitle: "Restart to install")
```

## Actions and Dismissal

```swift
@State private var isVisible = true

if isVisible {
    NoticeView("Trial ends soon", subtitle: "Three days left", image: Image.Base.notification) {
        Button("Upgrade") { save() }
            .buttonStyle(.primary)
    } closeAction: {
        isVisible = false
    }
}
```

`imageURL` loads the picture from the network instead.

## See Also

- <doc:Feedback>
