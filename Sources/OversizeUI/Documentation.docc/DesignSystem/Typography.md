# ``OversizeUI/Typography``

@Metadata {
    @DocumentationExtension(mergeBehavior: override)
}

Text styles that follow Dynamic Type and the theme's font designs.

## Overview

Each style is a view modifier built on `Font.TextStyle`. It accepts either a `Bool` (bold or not)
or a `Font.Weight`.

| Modifier | Default weight | Font design from theme |
|---|---|---|
| `largeTitle()`, `title()` | bold | `fontTitle` |
| `title2()`, `title3()` | bold | `fontTitle` |
| `headline()` | bold | `fontTitle` |
| `subheadline()` | regular | `fontTitle` |
| `body()` | regular | `fontParagraph` |
| `callout()`, `footnote()`, `caption()`, `caption2()` | regular | `fontOverline` |

## Usage

```swift
VStack(alignment: .leading) {
    Text("Screen Title").largeTitle()
    Text("Section").title3(.semibold)
    Text("Paragraph").body()
    Text("Note").caption(.medium)
}
```

## Font Design

``FontDesignType`` offers `.default`, `.serif`, `.round` and `.mono`. It is configured per group in
``ThemeSettings``:

```swift
struct FontDesignPicker: View {
    @Environment(\.theme) private var theme

    var body: some View {
        Button("Use rounded titles") {
            theme.fontTitle = .round
        }
    }
}
```

## See Also

- <doc:Theming>
- <doc:Colors>
- <doc:Spacing>
