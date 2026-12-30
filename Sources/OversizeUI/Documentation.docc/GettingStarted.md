# Getting Started

Add OversizeUI to a project, install a theme and build a first screen.

## Requirements

- **iOS**: 18.0+
- **macOS**: 15.0+
- **tvOS**: 18.0+
- **watchOS**: 11.0+
- **visionOS**: 2.0+
- **Swift**: 6.1+

``CalendarLayout``, ``DateField``, ``PhoneField`` and ``MaterialSurface`` are iOS only.
``ColorSelector`` is not available on tvOS and watchOS, ``URLField`` is limited to iOS and macOS,
``PriceField`` is not available on macOS and ``LoaderOverlayView`` is not available on watchOS.

Releases up to 3.22 support iOS 15 and macOS 13.

## Installation

In Xcode choose **File → Add Package Dependencies**, enter
`https://github.com/oversizedev/OversizeUI.git` and pick **Up to Next Major** from **4.0.0**.

In a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/oversizedev/OversizeUI.git", .upToNextMajor(from: "4.0.0")),
]
```

## Theming

Hold one ``ThemeSettings`` at app scope and pass that instance to `theme(_:)`:

```swift
@main
struct MyApp: App {
    @StateObject private var theme = ThemeSettings()

    var body: some Scene {
        WindowGroup {
            Text("Hello")
                .theme(theme)
                .preferredColorScheme(theme.appearance.colorScheme)
        }
    }
}
```

See <doc:Theming> for the available settings.

## A First Screen

``Layout`` takes native `Section`s and applies the design system's spacing and backgrounds.

```swift
struct ProfileView: View {
    @State private var name = ""
    @State private var isNewsletterEnabled = true

    var body: some View {
        NavigationStack {
            Layout("Profile") {
                Section("Personal Information") {
                    TextField("Name", text: $name)
                        .textFieldStyle(.default)
                }

                Section("Preferences") {
                    Switch("Newsletter", isOn: $isNewsletterEnabled)
                }

                Section {
                    Button("Save") {}
                        .buttonStyle(.primary)
                        .controlSize(.large)
                        .accent()
                }
            }
            .listLayoutStyle(.insetGrouped)
        }
    }
}
```

## Design Tokens

```swift
VStack(spacing: .small) {
    Text("Title").title2()
    Text("Subtitle").headline()
    Text("Body text")
        .body()
        .foregroundStyle(Color.onSurfaceSecondary)
}
.padding(.medium)
.background(Color.surfacePrimary)
```

## See Also

- ``Layout``
- <doc:Theming>
- <doc:Spacing>
- ``Typography``
