# ``OversizeUI/Surface``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

A container with a background, corner radius, border and shadow.

## Basic Usage

```swift
Surface {
    VStack(alignment: .leading, spacing: .xxSmall) {
        Text("Welcome").title3()
        Text("Get started with OversizeUI").body()
    }
}
```

## Title

The title, subtitle and trailing slot are laid out for you; do not build the header by hand.

```swift
Surface("Storage", subtitle: "12 of 50 GB") {
    ProgressView(value: 0.24)
} trailing: {
    Text("24%")
}
```

## Action

Pass an action to make the whole surface tappable. Do not put other buttons inside such a surface.

```swift
Surface {
    openAccount()
} label: {
    Text("Account")
}
```

```swift
Surface("Account", action: openAccount) {
    Text("Personal data and security")
}
```

## Style and Elevation

``SurfaceStyle`` has `.primary`, `.secondary`, `.tertiary` and `.clear`. Shadows use
``Elevation`` from `.z0` to `.z4`.

```swift
Surface {
    Text("Elevated")
}
.surfaceStyle(.secondary)
.surfaceElevation(.z2)
.surfaceRadius(.small)
```

> Important: Use `surfaceElevation(_:)`. ``Surface`` ignores `elevation(_:)`, which is read by
> buttons and ``MaterialSurface``.

## Borders and Background

All surface modifiers can be called in any order. These four do not reach surfaces nested in the
content:

```swift
Surface {
    Text("Outlined")
}
.surfaceBorderColor(.border)
.surfaceBorderWidth(1)
.surfaceBackgroundColor(.clear)
.surfaceClip()
```

## As a Modifier

```swift
Text("Card")
    .surface()
```

Pass an elevation to add a shadow:

```swift
Text("Card")
    .surface(.z2)
```

## Margins

The content is inset by `.medium`. A ``Row`` has its own insets, so remove the horizontal ones:

```swift
Surface {
    Row("Full width")
}
.surfaceContentRowMargins()
```

## Material

On iOS, ``MaterialSurface`` draws the surface with a system material:

```swift
MaterialSurface {
    Text("Translucent")
}
.surfaceStyle(.thinMaterial)
```

## See Also

- <doc:Theming>
- <doc:Colors>
