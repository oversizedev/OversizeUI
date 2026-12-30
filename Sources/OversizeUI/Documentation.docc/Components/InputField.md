# ``OversizeUI/InputField``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

The text field for forms: label, prompt, message, secure entry and slots in one component.

## Basic Usage

```swift
@State private var name = ""

InputField("Name", text: $name)
```

The label is passed once. It works as the placeholder, as the visible label and for VoiceOver.

## Message

Pass a ``FieldMessage`` to show a footnote; `nil` shows nothing. An error also draws a red border.

```swift
@State private var email = ""

InputField(
    "Email",
    text: $email,
    message: email.contains("@") ? nil : .error("Enter a valid email")
)
```

``FieldMessage`` is `.helper(_:)`, `.error(_:)` or `.success(_:)`. ``DateField``, ``Select``,
``MultiSelect``, ``URLField``, ``PhoneField``, ``PriceField`` and ``SegmentedControl`` take the same
parameter.

## Label Position

Set it once for the whole form. Every field reads it.

```swift
@State private var city = ""
@State private var birthday: Date?

VStack {
    InputField("City", text: $city, prompt: "Where do you live?")
    DateField("Birthday", selection: $birthday)
}
.fieldLabelPosition(.overInput)
```

| Value | Label |
|---|---|
| `.default` | Shown as the placeholder while the field is empty |
| `.adjacent` | Above the field |
| `.overInput` | Inside the field, above the text |

With `.default` a `prompt` replaces the visible label, so use `prompt` together with the other two.

## Secure Entry and Slots

```swift
@State private var password = ""
@State private var query = ""
@State private var weight = ""

VStack {
    InputField("Password", text: $password, isSecure: true)

    InputField("Search", text: $query) {
        Image.Base.search.icon()
    }

    InputField("Weight", text: $weight, trailing: {
        Text("kg")
    })
}
```

A single trailing closure is the leading slot.

## Focus and Keyboard

Standard modifiers work from the outside.

```swift
@FocusState private var isFocused: Bool
@State private var code = ""

InputField("Code", text: $code)
    .focused($isFocused)
    .submitLabel(.done)
    .onSubmit { isFocused = false }
```

## Migrating

| Before | After |
|---|---|
| `TextField("", text: $name).textFieldStyle(.placeholder("Name", text: $name))` | `InputField("Name", text: $name)` |
| `.fieldHelper($text, style: $style)`, `.validationHelper($validation)` | `message:` |
| `TextFieldExtended(secure: true)` | `isSecure: true` |
| `leadingImage:`, `trailingImage:` | `leading`, `trailing` slots |

## See Also

- <doc:TextField>
- <doc:Fields>
