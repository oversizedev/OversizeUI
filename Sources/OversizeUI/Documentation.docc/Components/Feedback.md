# Feedback

Transient messages, loading indicators and status screens.

## HUD and Snackbar

```swift
@State private var isCopied = false
@State private var isSaved = false

VStack {
    Button("Copy") { isCopied = true }
    Button("Save") { isSaved = true }
}
.hud("Copied", isPresented: $isCopied)
.snackbar("Changes saved", isPresented: $isSaved) {
    Button("Undo") { dismiss() }
}
```

The HUD hides itself after 5 seconds and the snackbar after 30. Pass `autoHide: false` to keep a HUD,
or use `hudLoader(_:isPresented:)` for a running task.

## Loader

Not available on watchOS.

```swift
@State private var isLoading = true

Text("Content")
    .loader("Syncing", isPresented: $isLoading)
```

## Empty, Error and Success

```swift
VStack {
    EmptyStateView(image: Image.Base.heart, title: "No favorites", subtitle: "Add your first one") {
        Button("Browse") { openAccount() }
    }
    .emptyStateSize(.compact)

    ErrorView(error: CocoaError(.fileNoSuchFile))

    SuccessView(title: "Done") {
        Button("Close") { dismiss() }
    }
}
```

## Content View

``ContentView`` is a general placeholder with an image, texts and actions.

```swift
ContentView(title: "Nothing here", subtitle: "Try another search")
```

## See Also

- ``NoticeView``
