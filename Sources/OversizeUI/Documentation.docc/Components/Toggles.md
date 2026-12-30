# Toggles

Switches, checkboxes and radio buttons.

## Switch

```swift
@State private var isOn = false

Switch("Notifications", subtitle: "Daily summary", isOn: $isOn)
```

## Checkbox

```swift
@State private var isAccepted = false

Checkbox("Accept terms", isOn: $isAccepted, alignment: .leading)
```

## Radio

``Radio`` shows a state and reports taps; ``RadioPicker`` manages a group.

```swift
@State private var plan = "Monthly"

VStack {
    Radio("Lifetime", isOn: plan == "Lifetime") {
        plan = "Lifetime"
    }

    RadioPicker(["Monthly", "Yearly"], selection: $plan) { item in
        Text(item)
    }
}
```

## Toggle Styles

The native `Toggle` accepts `.checkboxRow` and `.radio`:

```swift
@State private var isOn = false

VStack {
    Toggle("Checkbox", isOn: $isOn)
        .toggleStyle(.checkboxRow)

    Toggle("Radio", isOn: $isOn)
        .toggleStyle(.radio)
}
```

## See Also

- ``Select``
