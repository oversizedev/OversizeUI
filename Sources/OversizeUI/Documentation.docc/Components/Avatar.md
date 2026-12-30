# ``OversizeUI/Avatar``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A user picture with initials or an icon as a fallback.

## Basic Usage

```swift
HStack {
    Avatar(firstName: "John", lastName: "Doe")
    Avatar(avatar: Image.Base.heart)
    Avatar(icon: Image.Base.setting)
}
```

## Size

```swift
Avatar(firstName: "Ann")
    .controlSize(.large)
```

## Appearance

```swift
Avatar(firstName: "AI")
    .avatarBackground(.gradient([.blue, .purple]))
    .avatarOnBackground(.white)
    .avatarStroke(.accent, lineWidth: 2)
```

## See Also

- ``Row``
