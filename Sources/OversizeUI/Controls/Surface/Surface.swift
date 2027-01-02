//
// Copyright © 2021 Alexander Romanov
// Surface.swift, created on 14.05.2020
//

import SwiftUI

// swiftlint:disable opening_brace
public struct Surface<Label: View>: View {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.isAccent) private var isAccent: Bool
    @Environment(\.surfaceRadius) var surfaceRadius
    @Environment(\.surfaceContentMargins) var contentInsets: SwiftUI.EdgeInsets
    @Environment(\.surfaceElevation) private var elevation: Elevation
    @Environment(\.surfaceStyle) private var background: SurfaceStyle
    @Environment(\.surfaceBackgroundColor) private var backgroundColor: Color?
    @Environment(\.surfaceBorderColor) private var border: Color?
    @Environment(\.surfaceBorderWidth) private var borderWidth: CGFloat?
    @Environment(\.isSurfaceClipped) private var isSurfaceClipped: Bool

    private enum Constants {
        /// Colors
        static var colorPrimary: Color {
            Color.surfacePrimary
        }

        static var colorSecondary: Color {
            Color.surfaceSecondary
        }

        static var colorTertiary: Color {
            Color.surfaceTertiary
        }
    }

    private let label: Label
    private let action: (() -> Void)?

    @State var isHover = false

    public init(
        action: (() -> Void)? = nil,
        @ViewBuilder label: () -> Label
    ) {
        self.label = label()
        self.action = action
    }

    public var body: some View {
        if action != nil {
            actionableSurface
        } else {
            surface
        }
    }

    private var actionableSurface: some View {
        Button {
            action?()
        } label: {
            surface
                .contentShape(Rectangle())
        }
        .buttonStyle(SurfaceButtonStyle())
        #if os(macOS)
        .onHover { hover in
            isHover = hover
        }
        #endif
    }

    private var surface: some View {
        label
            .environment(\.surfaceBackgroundColor, nil)
            .environment(\.surfaceBorderColor, nil)
            .environment(\.surfaceBorderWidth, nil)
            .environment(\.isSurfaceClipped, false)
            .padding(contentInsets)
            .background {
                #if os(macOS)
                ZStack {
                    RoundedRectangle(
                        cornerRadius: surfaceRadius,
                        style: .continuous
                    )
                    .fill(surfaceBackgroundColor)
                    .shadowElevation(elevation)

                    if isHover {
                        RoundedRectangle(
                            cornerRadius: surfaceRadius,
                            style: .continuous
                        )
                        .fill(Color.onSurfaceTertiary.opacity(0.04))
                    }
                }
                #else
                RoundedRectangle(
                    cornerRadius: surfaceRadius,
                    style: .continuous
                )
                .fill(surfaceBackgroundColor)
                .shadowElevation(elevation)
                #endif
            }
            .overlay(
                RoundedRectangle(
                    cornerRadius: surfaceRadius,
                    style: .continuous
                )
                .strokeBorder(
                    strokeBorderColor,
                    lineWidth: strokeBorderLineWidth
                )
            )
            .if(isSurfaceClipped) { view in
                view.clipShape(
                    RoundedRectangle(
                        cornerRadius: surfaceRadius,
                        style: .continuous
                    )
                )
            }
    }

    private var strokeBorderColor: Color {
        if let border {
            border
        } else {
            if theme.borderSurface {
                Color.border
            } else {
                surfaceBackgroundColor
            }
        }
    }

    private var strokeBorderLineWidth: CGFloat {
        if let borderWidth {
            borderWidth
        } else {
            CGFloat(theme.borderSize)
        }
    }

    private var surfaceBackgroundColor: Color {
        if let backgroundColor {
            backgroundColor
        } else if isAccent {
            Color.accent
        } else {
            switch background {
            case .primary:
                Constants.colorPrimary
            case .secondary:
                Constants.colorSecondary
            case .tertiary:
                Constants.colorTertiary
            case .clear:
                Color.clear
            }
        }
    }
}

public struct SurfaceButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Self.Configuration) -> some View {
        configuration.label
            #if os(macOS)
            .scaleEffect(configuration.isPressed ? 0.99 : 1)
            #else
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            #endif
    }
}

public extension View {
    func surface() -> some View {
        Surface { self }
    }

    func surface(_ elevation: Elevation) -> some View {
        Surface { self }
            .surfaceElevation(elevation)
    }

    func surface(_ elevation: Elevation, background: SurfaceStyle) -> some View {
        Surface { self }
            .surfaceStyle(background)
            .surfaceElevation(elevation)
    }
}

// MARK: - Title

public extension Surface {
    init<Content: View, Trailing: View>(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil,
        @ViewBuilder content: () -> Content,
        @ViewBuilder trailing: () -> Trailing
    ) where Label == SurfaceContent<Content, Trailing> {
        self.init(action: action) {
            SurfaceContent(title, subtitle: subtitle, content: content, trailing: trailing)
        }
    }
}

public extension Surface {
    init<Content: View>(
        _ title: String,
        subtitle: String? = nil,
        action: (() -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) where Label == SurfaceContent<Content, EmptyView> {
        self.init(action: action) {
            SurfaceContent(title, subtitle: subtitle, content: content, trailing: { EmptyView() })
        }
    }
}

// MARK: - Previews

#Preview {
    VStack {
        Surface {
            Row("Title") {}
        }
        .surfaceContentRowMargins()

        Surface("Storage", subtitle: "12 of 50 GB") {
            Text("Content")
        } trailing: {
            Image.Base.calendar.icon()
        }

        Surface {
            Text("Text")
                .title3()
                .onSurfacePrimary()
        }
        .surfaceStyle(.secondary)

        Surface {
            Text("Text")
                .title3()
                .onSurfacePrimary()
        }
        .surfaceBorderColor(.surfaceSecondary)
        .surfaceStyle(.primary)
        .preferredColorScheme(.dark)

        Surface { HStack {
            Spacer()
            Text("Text")
            Spacer()
        }}
        .surfaceStyle(.primary)
        .surfaceElevation(.z2)
        .surfaceRadius(.zero)

        Surface { HStack {
            Text("Text")
            Spacer()
        }}
        .surfaceElevation(.z1)
        .surfaceContentMargins(.large)
    }
    .padding()
}
