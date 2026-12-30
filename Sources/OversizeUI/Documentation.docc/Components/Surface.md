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

Pass an action to make the surface tappable:

```swift
Surface {
    openAccount()
} label: {
    Row("Account")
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

These modifiers are methods of ``Surface``, so call them before environment modifiers:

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
