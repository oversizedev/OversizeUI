//
// Copyright © 2025 Alexander Romanov
// ButtonType.swift, created on 18.05.2025
//

import SwiftUI

public struct IconButtonStyle: ButtonStyle {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.isEnabled) private var isEnabled: Bool
    @Environment(\.isLoading) private var isLoading: Bool
    @Environment(\.isAccent) private var isAccent: Bool
    @Environment(\.elevation) private var elevation: Elevation
    @Environment(\.isBordered) var isBordered: Bool
    #if !os(tvOS)
    @Environment(\.controlSize) var controlSize: ControlSize
    #endif

    private let type: ButtonType

    public init(_ type: ButtonType) {
        self.type = type
    }

    public func makeBody(configuration: Self.Configuration) -> some View {
        if #available(iOS 26.0, macOS 26.0, tvOS 26.0, watchOS 26.0, *) {
            configuration.label
                .body(.semibold)
                .opacity(isLoading ? 0 : 1)
                .foregroundColor(palette(for: configuration.role).foreground.opacity(foregroundOpacity))
                .padding(padding)
                .if(type != .quaternary, then: {
                    $0
                        .background(background(for: configuration.role))
                        .glassEffect(.clear.interactive(), in: Circle())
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
                .padding(padding)
                .background(background(for: configuration.role))
                .overlay(loadingView(for: configuration.role, label: configuration.label))
                .scaleEffect(configuration.isPressed ? 0.95 : 1)
                .shadowElevation(isEnabled ? elevation : .z0)
                .allowsHitTesting(!isLoading)
        }
    }

    @ViewBuilder
    private func background(for role: ButtonRole?) -> some View {
        if type != .quaternary {
            Circle()
                .fill(palette(for: role).background
                    .opacity(backgroundOpacity))
                .overlay {
                    Capsule()
                        .strokeBorder(Color.onSurfacePrimary.opacity(0.15), lineWidth: 2)
                        .opacity(isBordered || theme.borderButtons ? 1 : 0)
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

    private var padding: CGFloat {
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
}

public extension ButtonStyle where Self == IconButtonStyle {
    static var iconPrimary: IconButtonStyle {
        IconButtonStyle(.primary)
    }

    static var iconSecondary: IconButtonStyle {
        IconButtonStyle(.secondary)
    }

    static var iconTertiary: IconButtonStyle {
        IconButtonStyle(.tertiary)
    }

    static var iconQuaternary: IconButtonStyle {
        IconButtonStyle(.quaternary)
    }
}

struct IconButtons: View {
    var body: some View {
        Group {
            Button(role: .cancel) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(.iconPrimary)

            Button(role: .destructive) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(.iconPrimary)

            Button {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(.iconPrimary)

            Button(role: .cancel) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.secondary))

            Button(role: .destructive) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.secondary))

            Button {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.secondary))
        }
        Group {
            Button(role: .cancel) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.tertiary))

            Button(role: .destructive) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.tertiary))

            Button {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.tertiary))

            Button(role: .cancel) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.quaternary))

            Button(role: .destructive) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.quaternary))

            Button {} label: {
                Image.Base.arrowLeft.templated
            }

            .buttonStyle(IconButtonStyle(.quaternary))
        }
    }
}

@available(tvOS, unavailable)
#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text("Regular")
                .title()

            Button(role: .cancel) {} label: {
                Image.Base.arrowLeft.templated
            }
            .buttonStyle(IconButtonStyle(.primary))

            HStack {
                VStack(spacing: 16) {
                    IconButtons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    IconButtons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    IconButtons()
                }
                .disabled(true)
            }

            Text("Small")
                .bold()
                .title()

            HStack {
                VStack(spacing: 16) {
                    IconButtons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    IconButtons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    IconButtons()
                }
                .disabled(true)

                VStack(spacing: 16) {
                    IconButtons()
                }
                .accent()
                .disabled(true)
            }
            .controlSize(.small)

            Text("Mini")
                .title()

            HStack {
                VStack(spacing: 16) {
                    IconButtons()
                }
                .controlBorderShape(.capsule)

                VStack(spacing: 16) {
                    IconButtons()
                }
                .accent()
                .bordered()

                VStack(spacing: 16) {
                    IconButtons()
                }
                .disabled(true)

                VStack(spacing: 16) {
                    IconButtons()
                }
                .accent()
                .disabled(true)
            }
            .controlSize(.mini)
        }
        .padding()
    }
}
