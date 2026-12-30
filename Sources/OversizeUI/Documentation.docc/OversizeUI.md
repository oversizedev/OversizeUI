# ``OversizeUI``

A modern SwiftUI component library designed to accelerate app development while maintaining design consistency.

## Overview

OversizeUI is a comprehensive SwiftUI component library that provides production-ready UI components following modern design principles. Built with accessibility, theming, and developer experience in mind, OversizeUI enables developers to create beautiful, consistent applications across all Apple platforms.

### Key Features

- **Complete Design System**: Cohesive visual language with customizable themes
- **Native Accessibility**: Built on SwiftUI controls, so VoiceOver and Dynamic Type work as usual
- **Dark Mode Support**: Native dark theme support with automatic color adaptation
- **Multi-Platform**: iOS, macOS, tvOS, watchOS, and visionOS support
- **Highly Customizable**: Flexible theming system with extensive customization options
- **Well Documented**: Comprehensive documentation with live examples

### Quick Start

```swift
import SwiftUI
import OversizeUI

struct RootView: View {
    @State private var name = ""
    @State private var helper = "We use this to greet you"
    @State private var helperStyle: FieldHelperStyle = .helperText

    var body: some View {
        VStack(spacing: .medium) {
            TextField("Enter your name", text: $name)
                .textFieldStyle(.default)
                .fieldHelper($helper, style: $helperStyle)

            Button("Get Started") {
                guard name.isEmpty == false else {
                    helper = "Name is required"
                    helperStyle = .errorText
                    return
                }
                print("Welcome, \(name)!")
            }
            .buttonStyle(.primary)
            .controlSize(.large)
            .accent()
        }
        .padding()
        .surface()
    }
}
```

## Topics

### Getting Started

- <doc:GettingStarted>
- <doc:ChoosingComponents>
- <doc:Architecture>
- <doc:Theming>

### Layouts

- ``Layout``
- ``ListLayout``
- ``CoverLayout``
- ``ListCoverLayout``
- ``CalendarLayout``
- <doc:Section>

### Interface Components

- ``Avatar``
- <doc:Button>
- ``ColorSelector``
- ``GridSelect``
- ``Icon``
- ``InputField``
- <doc:TextField>
- ``Row``
- ``SegmentedControl``
- ``Select``
- ``Surface``
- ``NoticeView``
- <doc:Fields>
- <doc:Toggles>
- <doc:Feedback>
- <doc:Elements>

### Design System

- ``Typography``
- <doc:Colors>
- <doc:Spacing>
- <doc:Icons>

### Best Practices

- <doc:Accessibility>
- <doc:BestPractices>

## See Also

- [Figma Design System](https://www.figma.com/community/file/1144847542164788208)
- [GitHub Repository](https://github.com/oversizedev/OversizeUI)
- [Example App](https://github.com/oversizedev/OversizeUI/tree/main/Example)