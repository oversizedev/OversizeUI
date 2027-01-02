# Choosing Components

One correct way to do each common task, and the mistake to avoid.

## Overview

Find the task, copy the example, then change its content. Every example uses only the public API and
needs no extra modifiers to look right.

| Task | Use | Not |
|---|---|---|
| Text input in a form | ``InputField`` | `TextField` with a hand-made label and error text |
| Date, choice, link, phone, price | ``DateField``, ``Select``, ``URLField``, ``PhoneField``, ``PriceField`` | A button styled as a field |
| Footnote or error under a field | `message:` | `Text` below the field |
| One of a few options, always visible | ``SegmentedControl`` | A row of buttons |
| One of many options | ``Select`` | ``SegmentedControl`` with scrolling |
| Card with a title | ``Surface`` with a title | `VStack` with a background and a corner radius |
| Line with a title and an icon | ``Row`` | `HStack` with `Spacer()` |
| Line inside `List` or ``ListLayout`` | ``ListRow`` | ``Row`` |
| Screen made of sections | ``Layout`` | `ScrollView` with a `VStack` |

## Form

Set the label position once, on the container. Give the label once, as the first argument.

```swift
@State private var name = ""
@State private var birthday: Date?
@State private var isNameMissing = false

VStack(spacing: .small) {
    InputField(
        "Name",
        text: $name,
        message: isNameMissing ? .error("Enter your name") : nil
    )

    DateField("Birthday", selection: $birthday)
}
.fieldLabelPosition(.overInput)
```

Common mistakes:

- A field without a label. VoiceOver reads the label even when it is not visible.
- `controlRadius(_:)` on a form. Fields have their own radius and ignore it.
- An empty string instead of `nil` when there is no message.

## Segments

```swift
@State private var period = "Day"

SegmentedControl(["Day", "Week"], selection: $period) { item in
    Text(item)
}
.segmentedControlStyle(.island)
.segmentedControlSelection(.accent)
```

Common mistakes:

- Drawing the selected state inside the segment. The control draws it.
- A `tag` of another type than the selection. Such a segment cannot be selected.

## Buttons

```swift
VStack(spacing: .xxSmall) {
    Button("Save") { save() }
        .buttonStyle(.primary)
        .accent()

    Button("Cancel") { dismiss() }
        .buttonStyle(.tertiary)
}
.buttonWidth(.fill)
.controlSize(.large)
```

Common mistakes:

- `.frame(maxWidth: .infinity)` on the button. It stretches the empty area, not the background; use
  `buttonWidth(_:)`.
- A background or a corner radius on top of a button style.

## Card

```swift
Surface("Storage", subtitle: "12 of 50 GB") {
    ProgressView(value: 0.24)
} trailing: {
    Text("24%")
}
```

Rows bring their own insets, so remove the horizontal margins of the card:

```swift
Surface {
    Row("Account")
}
.surfaceContentRowMargins()
```

Common mistakes:

- `elevation(_:)` on a surface. Use `surfaceElevation(_:)`.
- `padding(_:)` inside the card in addition to its margins. Use `surfaceContentMargins(_:)`.

## Rows

```swift
@State private var isOn = true

VStack(spacing: .zero) {
    Row("Calendar", subtitle: "Sync events") {
        Icon(Image.Base.calendar)
    }

    Row("Reminders", trailing: {
        Toggle("", isOn: $isOn)
            .labelsHidden()
    })
}
```

Common mistakes:

- A bare `Image` as an icon. It is treated as a picture and grows when the row has a subtitle; use
  ``Icon`` or `rowLeadingSize(_:)`.
- `padding(_:)` around a row. Use `rowContentMargins(_:)`.

## Tokens

Spacing comes from ``Space``, text from ``Typography`` modifiers, icons from `Image.Base`. The
repository has a ready SwiftLint configuration, `Templates/oversizeui.swiftlint.yml`, that reports
numbers in `padding` and `spacing`, system font sizes and SF Symbols, and names the replacement.

## Pushed Pickers

``SelectPicker`` and ``MultiSelectPicker`` show a close button for sheets. Hide it when you push
one with a `NavigationLink`:

```swift
NavigationLink("Size") {
    SelectPicker("Size", ["S", "M", "L"], selection: $size) { item, _ in
        Text(item)
    }
    .selectPickerCloseButton(.hidden)
}
```

## See Also

- <doc:BestPractices>
- <doc:Spacing>
