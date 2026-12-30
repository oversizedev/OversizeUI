# TextField

Styles and helpers for the native SwiftUI `TextField`.

## Style

```swift
@State private var name = ""

TextField("Name", text: $name)
    .textFieldStyle(.default)
```

## Label Position

``FieldLabelPosition`` is `.default`, `.adjacent` or `.overInput`.

```swift
@State private var city = ""

TextField("City", text: $city)
    .textFieldStyle(.placeholder("City", text: $city))
    .fieldLabelPosition(.overInput)
```

## Title and Helper Text

`fieldHelper` takes bindings, so the text and style can change with validation.
``FieldHelperStyle`` has `.none`, `.helperText`, `.errorText` and `.sussesText` (spelled this way in
the API).

```swift
@State private var email = ""
@State private var helper = "We will not share it"
@State private var helperStyle: FieldHelperStyle = .helperText

TextField("Email", text: $email)
    .textFieldStyle(.default)
    .fieldTitle("Email")
    .fieldHelper($helper, style: $helperStyle)
```

## Validation

```swift
@State private var password = ""
@State private var validation: Validation = .failure(message: "Too short")

SecureField("Password", text: $password)
    .textFieldStyle(.default)
    .validationHelper($validation)
```

## Extended Field

``TextFieldExtended`` adds leading and trailing images and a secure mode. The `trallingImage`
parameter is spelled this way in the API.

```swift
@State private var query = ""

TextFieldExtended("Search", text: $query, leadingImage: Image.Base.heart)
```

## Multiline

```swift
@State private var notes = ""

TextEditor(text: $notes)
    .textEditorPlaceholder("Notes", text: $notes)
    .frame(height: 120)
```

## See Also

- <doc:Fields>
