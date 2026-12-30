# TextField

A style for the native SwiftUI `TextField`. For forms use ``InputField``.

## Style

`.default` draws the background and the focus border. The field has no label or message.

```swift
@State private var name = ""

TextField("Name", text: $name)
    .textFieldStyle(.default)
```

## Multiline

```swift
@State private var notes = ""

TextEditor(text: $notes)
    .textEditorPlaceholder("Notes", text: $notes)
    .frame(height: 120)
```

## See Also

- ``InputField``
- <doc:Fields>
