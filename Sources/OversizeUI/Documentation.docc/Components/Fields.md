# Fields

Ready-made input fields for dates, phones, prices, links and ratings.

## Date

iOS only. An optional binding lets the field start empty.

```swift
@State private var date = Date()
@State private var deadline: Date?

VStack {
    DateField("Start", selection: $date)
    DateField("Deadline", selection: $deadline)
}
```

## Phone, Price and URL

``PhoneField`` is iOS only, ``URLField`` is available on iOS and macOS. ``URLField`` checks the link
when editing ends and shows its own error. A link needs a scheme and a host; an address without a
scheme, such as `oversize.design`, gets `https://`. `mailto:`, `tel:` and `sms:` links are accepted too.

``PriceField`` shows the currency symbol of the current locale.

```swift
@State private var phone = ""
@State private var amount: Decimal = 0
@State private var url: URL?

VStack {
    PhoneField("Phone", phone: $phone)
    PriceField("Price", amount: $amount, currency: .init("USD"))
    URLField("Website", url: $url, prompt: "https://example.com")
}
.fieldLabelPosition(.overInput)
```

All of them take `message:`; see ``InputField`` for messages and label positions.

## Field Editor

``FieldEditor`` is a labelled text field with helper text, images and a trailing action.

```swift
@State private var name = ""

FieldEditor("Your name", placeholder: "Name", text: $name, helperText: "Shown on your profile") {
    Button("Clear") { name = "" }
}
```

## Rating

```swift
@State private var rating: Int?

RatingPickerView("Rating", rating: $rating)
```

## Keyboard Toolbar

The `.keyboard` toolbar placement used here exists on iOS and macOS only.

```swift
@State private var text = ""

TextField("Message", text: $text)
    .toolbar {
        ToolbarItemGroup(placement: .keyboard) {
            KeyboardToolbar {
                Button("Clear") { text = "" }
            } doneAction: {
                dismiss()
            }
        }
    }
```

## See Also

- ``InputField``
- <doc:TextField>
