//
// Copyright © 2021 Alexander Romanov
// Button.swift, created on 10.02.2021
//

import SwiftUI

/// Semantic button types that define visual hierarchy and user interaction patterns.
///
/// Use these button types to create consistent visual hierarchy in your interface:
/// - Use ``primary`` for the main call-to-action
/// - Use ``secondary`` for important but alternative actions
/// - Use ``tertiary`` for supplementary actions
/// - Use ``quaternary`` for minimal actions with low visual weight
///
/// ```swift
/// Button("Save") { save() }
///     .buttonStyle(.primary)
///
/// Button("Cancel") { cancel() }
///     .buttonStyle(.tertiary)
/// ```
public enum ButtonType: Int, CaseIterable {
    /// Primary button style for main call-to-action buttons.
    case primary

    /// Secondary button style for important alternative actions.
    case secondary

    /// Tertiary button style for supplementary actions.
    case tertiary

    /// Quaternary button style for minimal actions with low visual weight.
    case quaternary
}

/// A comprehensive button style that provides semantic styling with theme integration.
///
/// `OversizeButtonStyle` implements the design system's button styling with support for:
/// - Multiple button types (primary, secondary, tertiary, quaternary)
/// - Loading states with spinner overlays
/// - Accessibility features including proper contrast and touch targets
/// - Theme integration with accent colors and customization
/// - Platform-appropriate styling and behavior
///
/// The button style automatically adapts to:
/// - Light and dark appearance modes
/// - Different control sizes (mini, small, regular, large)
/// - Accessibility settings like increased contrast and Dynamic Type
/// - Platform conventions (iOS, macOS, tvOS, watchOS)
///
/// ```swift
/// Button("Primary Action") { performAction() }
///     .buttonStyle(.primary)
///     .controlSize(.large)
///     .accent()
/// ```
///
/// On iOS 26, macOS 26 and later the button is always a Liquid Glass capsule:
/// `controlBorderShape(_:)`, `bordered()` and `elevation(_:)` have no effect.
///
/// ## Topics
///
/// ### Creating Button Styles
/// - ``init(_:)``
/// - ``ButtonType``
///
/// ### Styling Options
/// - ``accent()``
/// - ``bordered()``
/// - ``loading(_:)``
///
/// ## See Also
/// - <doc:Components/Button>
/// - ``ButtonType``
public struct OversizeButtonStyle: ButtonStyle {
    /// Environment values for theme customization.
    @Environment(\.theme) private var theme: ThemeSettings

    /// Environment value indicating if the button is enabled.
    @Environment(\.isEnabled) private var isEnabled: Bool

    /// Environment value indicating if the button is in loading state.
    @Environment(\.isLoading) private var isLoading: Bool

    /// Environment value indicating if accent styling should be applied.
    @Environment(\.isAccent) private var isAccent: Bool

    /// Environment value for the button's elevation/shadow level.
    @Environment(\.elevation) private var elevation: Elevation

    /// Environment value for the button's border shape.
    @Environment(\.controlBorderShape) var controlBorderShape: ControlBorderShape

    /// Environment value indicating if the button should have a border.
    @Environment(\.isBordered) var isBordered: Bool

    #if !os(tvOS)
    /// Environment value for the button's control size.
    @Environment(\.controlSize) var controlSize: ControlSize
    #endif

    /// Environment value for the button's width. `nil` keeps the default of the control size.
    @Environment(\.buttonWidth) private var buttonWidth: ButtonWidth?

    /// The semantic type of button determining its visual style.
    private let type: ButtonType

    /// Whether the button should expand to fill available width.
    private let isInfinityWidth: Bool?

    /// Creates a button style with the specified type and width behavior.
    ///
    /// - Parameter type: The semantic button type determining visual hierarchy
    public init(_ type: ButtonType) {
        self.type = type
        isInfinityWidth = nil
    }

    @available(*, deprecated, message: "Use init(_:) and buttonWidth(_:)")
    public init(_ type: ButtonType, infinityWidth: Bool?) {
        self.type = type
        isInfinityWidth = infinityWidth
    }

    public func makeBody(configuration: Self.Configuration) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            configuration.label
                .body(.semibold)
                .opacity(isLoading ? 0 : 1)
                .foregroundColor(palette(for: configuration.role).foreground.opacity(foregroundOpacity))
                .padding(.horizontal, horizontalPadding)
                .padding(.vertical, verticalPadding)
                .frame(maxWidth: maxWidth)
                .if(type != .quaternary, then: {
                    $0
                        .background(background(for: configuration.role))
                        .glassEffect(.clear.interactive())
                        .overlay {
                            if type == .secondary {
                                Capsule()
                                    .strokeBorder(Color.onSurfacePrimary.opacity(0.15), lineWidth: 1)
                                    .allowsHitTesting(false)
                            }
                        }
                }, else: {
                    $0
                        .scaleEffect(configuration.isPressed ? 1.15 : 1)
                        .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
                })
                .overlay(loadingView(for: configuration.role, label: configuration.label))
                .allowsHitTesting(!isLoading)
        } else {
            configuration.label
                .body(.semibold)
                .opacity(isLoading ? 0 : 1)
                .foregroundColor(palette(for: configuration.role).foreground.opacity(foregroundOpacity))
                .padding(.horizontal, horizontalPadding)
                .padding(.vertical, verticalPadding)
                .frame(maxWidth: maxWidth)
                .background(background(for: configuration.role))
                .overlay(loadingView(for: configuration.role, label: configuration.label))
                .scaleEffect(configuration.isPressed ? 0.95 : 1)
                .shadowElevation(isEnabled ? elevation : .z0)
                .allowsHitTesting(!isLoading)
        }
    }

    @ViewBuilder
    private func background(for role: ButtonRole?) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            Capsule()
                .fill(palette(for: role).background.opacity(backgroundOpacity))

        } else {
            if type != .quaternary {
                switch controlBorderShape {
                case .capsule:
                    Capsule()
                        .fill(palette(for: role).background
                            .opacity(backgroundOpacity))
                        .overlay {
                            Capsule()
                                .strokeBorder(Color.onSurfacePrimary.opacity(0.15), lineWidth: 2)
                                .opacity(isBordered || theme.borderButtons ? 1 : 0)
                        }

                case let .roundedRectangle(radius):
                    RoundedRectangle(cornerRadius: radius != .medium ? radius.rawValue : theme.radius, style: .continuous)
                        .fill(palette(for: role).background
                            .opacity(backgroundOpacity))
                        .overlay {
                            RoundedRectangle(cornerRadius: radius != .medium ? radius.rawValue : theme.radius, style: .continuous)
                                .strokeBorder(Color.onSurfacePrimary.opacity(0.15), lineWidth: 2)
                                .opacity(isBordered || theme.borderButtons ? 1 : 0)
                        }
                }
            }
        }
    }

    private func palette(for role: ButtonRole?) -> ButtonPalette {
        ButtonPalette(type: type, role: role, isAccent: isAccent)
    }

    @ViewBuilder
    private func loadingView(for role: ButtonRole?, label: some View) -> some View {
        if isLoading {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: palette(for: role).foreground))
                .accessibilityLabel { _ in label }
        }
    }

    private var horizontalPadding: CGFloat {
        #if os(tvOS)
        .medium
        #else
        switch controlSize {
        case .mini:
            switch controlBorderShape {
            case .capsule:
                .xSmall
            case .roundedRectangle:
                .xxSmall
            }
        case .small:
            .small
        case .regular:
            .small
        case .large, .extraLarge:
            .medium
        @unknown default:
            .zero
        }
        #endif
    }

    private var verticalPadding: CGFloat {
        #if os(tvOS)
        .medium
        #else
        switch controlSize {
        case .mini:
            .xxxSmall
        case .small:
            .xxSmall
        case .regular:
            .xSmall
        case .large:
            .small
        case .extraLarge:
            .medium
        @unknown default:
            .zero
        }
        #endif
    }

    private var backgroundOpacity: CGFloat {
        isEnabled ? 1 : 0.5
    }

    private var foregroundOpacity: CGFloat {
        isEnabled ? 1 : 0.7
    }

    private var maxWidth: CGFloat? {
        width == .fill ? .infinity : nil
    }

    private var width: ButtonWidth {
        #if os(tvOS)
        buttonWidth ?? .fit
        #else
        if let isInfinityWidth {
            isInfinityWidth ? .fill : .fit
        } else if let buttonWidth {
            buttonWidth
        } else {
            controlSize == .regular ? .fill : .fit
        }
        #endif
    }
}

public extension ButtonStyle where Self == OversizeButtonStyle {
    static var primary: OversizeButtonStyle {
        OversizeButtonStyle(.primary)
    }

    static var secondary: OversizeButtonStyle {
        OversizeButtonStyle(.secondary)
    }

    static var tertiary: OversizeButtonStyle {
        OversizeButtonStyle(.tertiary)
    }

    static var quaternary: OversizeButtonStyle {
        OversizeButtonStyle(.quaternary)
    }

    @available(*, deprecated, message: "Use buttonWidth(_:)")
    static func primary(infinityWidth: Bool?) -> OversizeButtonStyle {
        OversizeButtonStyle(.primary, infinityWidth: infinityWidth)
    }

    @available(*, deprecated, message: "Use buttonWidth(_:)")
    static func secondary(infinityWidth: Bool?) -> OversizeButtonStyle {
        OversizeButtonStyle(.secondary, infinityWidth: infinityWidth)
    }

    @available(*, deprecated, message: "Use buttonWidth(_:)")
    static func tertiary(infinityWidth: Bool?) -> OversizeButtonStyle {
        OversizeButtonStyle(.tertiary, infinityWidth: infinityWidth)
    }

    @available(*, deprecated, message: "Use buttonWidth(_:)")
    static func quaternary(infinityWidth: Bool?) -> OversizeButtonStyle {
        OversizeButtonStyle(.quaternary, infinityWidth: infinityWidth)
    }
}

struct Buttons: View {
    var body: some View {
        Group {
            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(.primary)

            Button(role: .destructive) {} label: {
                Text("Button")
            }
            .buttonStyle(.primary)

            Button {} label: {
                Text("Button")
            }
            .buttonStyle(.primary)

            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.secondary))

            Button(role: .destructive) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.secondary))

            Button {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.secondary))
        }
        Group {
            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.tertiary))

            Button(role: .destructive) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.tertiary))

            Button {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.tertiary))

            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.quaternary))

            Button(role: .destructive) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.quaternary))

            Button {} label: {
                Text("Button")
            }

            .buttonStyle(OversizeButtonStyle(.quaternary))
        }
    }
}

@available(tvOS, unavailable)
#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text("Large")
                .title()

            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.primary))
            .controlSize(.large)

            HStack {
                VStack(spacing: 16) {
                    Buttons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    Buttons()
                }
                .disabled(true)
            }
            .controlSize(.large)

            Text("Regular")
                .title()

            Button(role: .cancel) {} label: {
                Text("Button")
            }
            .buttonStyle(OversizeButtonStyle(.primary))

            HStack {
                VStack(spacing: 16) {
                    Buttons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    Buttons()
                }
                .disabled(true)
            }

            Text("Small")
                .bold()
                .title()

            HStack {
                VStack(spacing: 16) {
                    Buttons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    Buttons()
                }
                .disabled(true)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .disabled(true)
            }
            .controlSize(.small)

            Text("Mini")
                .title()

            HStack {
                VStack(spacing: 16) {
                    Buttons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    Buttons()
                }
                .disabled(true)

                VStack(spacing: 16) {
                    Buttons()
                }
                .accent()
                .disabled(true)
            }
            .controlSize(.mini)
        }
        .padding()
    }
}
