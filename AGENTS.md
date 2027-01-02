# Repository Guidelines

## Project Overview

OversizeUI is a SwiftUI component library with theming and design tokens, distributed as a Swift
package (Swift tools 6.1). Minimum platforms: iOS 18, macOS 15, tvOS 18, watchOS 11, visionOS 2.

## Project Structure

- `Sources/OversizeUI/`
  - `Controls/` components and their styles, one folder per component.
  - `Layouts/` `Layout`, `ListLayout`, `CoverLayout`, `ListCoverLayout`, `CalendarLayout` and their
    section views.
  - `Status/` `EmptyStateView`, `ErrorView`, `SuccessView`.
  - `Core/` design tokens, theming, environment keys, view modifiers.
  - `Shapes/` and `Extensions/` drawing primitives and SwiftUI conveniences.
  - `Resources/` asset catalogs.
  - `Documentation.docc/` DocC articles, published to GitHub Pages.
- `Templates/` SwiftGen templates for the asset code and SwiftLint rules for apps.
- `Tests/OversizeUITests/` package unit tests.
- `Example/` multi-platform demo app and its UI tests; shared code in `Example/Shared/`.

## Build, Test and Development

- Build and test through the example project:
  `xcodebuild -project Example/Example.xcodeproj -scheme "Example (iOS)" -destination "platform=iOS Simulator,name=iPhone 17 Pro" test CODE_SIGNING_ALLOWED=NO`
  The scheme runs both the UI tests and the package tests.
- `swiftlint` checks style rules from `.swiftlint.yml`.
- `swiftformat .` formats sources using `.swiftformat`.

## CI

- `.github/workflows/ci.yml` builds the package and the example app for every platform, runs the
  tests and bumps the version on `main`.
- `.github/workflows/docs.yml` publishes DocC to GitHub Pages on pushes to `main`.
- `.github/workflows/release.yml` creates a GitHub release for version tags.

## Coding Style

- Swift 6 and SwiftUI conventions; async/await and actors when concurrency is needed.
- No comments except `// MARK:` sections.
- `PascalCase` for types, `camelCase` for members. New components go to
  `Sources/OversizeUI/Controls/<ComponentName>/` with matching file names.
- No `+` in new file names.
- Use design tokens: `Space` for spacing, `Elevation` (`.z0`–`.z4`) for shadows, semantic `Color`
  members, typography modifiers such as `.title2()` and `.body()`.
- Read the theme with `@Environment(\.theme)`. `ThemeSettings` is a value type over `UserDefaults`
  tracked with Observation through `@ThemeValue`; do not add `@unchecked Sendable` types.
- Component parameters go in this order: label, data or binding, prompt, `message:`, options, slots.
  Content goes to `@ViewBuilder` slots; appearance goes to environment modifiers with enum values.
- Do not add initializers for a concrete generic type (`where Label == Image`) that change layout.
- Configure components with environment keys from `Core/EnvironmentKeys/`
  (`XYZEnvironment.swift` holds the key, its values and the view modifier).
- Guard platform differences with `#if os(...)`. macOS defaults to visible borders and a smaller
  radius than iOS.

## Testing

- Unit tests in `Tests/OversizeUITests/` use Swift Testing and XCTest; write new ones with Swift
  Testing.
- Example UI tests use XCUITest. Each demo screen has a `<Component>Test` subclassing `BaseTest`,
  which opens the screen by its title from `Example/Shared/Demos.swift`.
- New demo screens go in `Example/Shared/DemoPages/`, must be registered in `Demos.swift`, and need
  accessibility identifiers on interactive elements.
- Demo screens use `DemoScreen("Title")` with `DemoSectionView` sections: `.content` (default) for
  padded controls, `.rows` for `Row`-like components that bring their own margins, `.cards` for
  components that draw their own surface. Layout and full-screen status demos use the component
  they show as the root.

## Components and Documentation

- Add `#Preview` to new views. Repeat the type's `@available` annotations on previews and keep them
  inside any `#if os` guard that wraps the type.
- Public API changes update `README.md` and `Documentation.docc/` in the same change. Documentation
  examples must compile.

- When a component's API changes, update its example in
  `Documentation.docc/Articles/ChoosingComponents.md`; agents building screens copy from it.

## Commits and Pull Requests

- Short, imperative, capitalized commit messages (`Fix spaces`, `Rename colors`).
- Pull requests describe the change and its user-facing effect, with screenshots for UI updates.
