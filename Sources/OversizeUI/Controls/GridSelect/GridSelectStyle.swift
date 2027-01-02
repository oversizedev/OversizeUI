//
// Copyright © 2021 Alexander Romanov
// GridSelectStyle.swift, created on 11.09.2021
//

import SwiftUI

// MARK: - Styles

public enum GridSelectStyleType {
    case `default`(selected: GridSelectSelectionStyle = .accentSurface, icon: GridSelectSelectionIconStyle = .none)
    case onlySelection(selected: GridSelectSelectionStyle = .shadowSurface, icon: GridSelectSelectionIconStyle = .none)
}

public extension View {
    func gridSelectStyle(_ style: GridSelectStyleType) -> some View {
        switch style {
        case let .default(selected: selected, icon: icon):
            let style: IslandGridSelectStyle = .init()

            return environment(\.gridSelectStyle, AnyGridSelectStyle(
                selectionStyle: selected,
                unselectionStyle: style.unselectionStyle,
                icon: icon,
                style: style
            ))
        case let .onlySelection(selected: selected, icon: icon):
            let style: SelectionOnlyGridSelectStyle = .init()

            return environment(\.gridSelectStyle, AnyGridSelectStyle(
                selectionStyle: selected,
                unselectionStyle: style.unselectionStyle,
                icon: icon,
                style: style
            ))
        }
    }
}

public struct IslandGridSelectStyle: GridSelectStyle {
    public init() {}
    public var selectionStyle: GridSelectSelectionStyle = .accentSurface
    public var unselectionStyle: GridSelectUnselectionStyle = .surface
    public var icon: GridSelectSelectionIconStyle = .none

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}

public struct SelectionOnlyGridSelectStyle: GridSelectStyle {
    public init() {}
    public var selectionStyle: GridSelectSelectionStyle = .shadowSurface
    public var unselectionStyle: GridSelectUnselectionStyle = .clean
    public var icon: GridSelectSelectionIconStyle = .none

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}

// MARK: - Support

public enum GridSelectSelectionIconStyle: Sendable {
    case none
    case checkbox(alignment: Alignment = .bottomTrailing)
    case radio(alignment: Alignment = .bottomTrailing)
}

public enum GridSelectSelectionStyle: Sendable {
    case shadowSurface
    case graySurface
    case accentSurface
}

public enum GridSelectUnselectionStyle: Sendable {
    case clean
    case surface
}

public protocol GridSelectStyle: Sendable {
    associatedtype Body: View
    typealias Configuration = GridSelectConfiguration

    var selectionStyle: GridSelectSelectionStyle { get }
    var unselectionStyle: GridSelectUnselectionStyle { get }
    var icon: GridSelectSelectionIconStyle { get }

    func makeBody(configuration: Self.Configuration) -> Self.Body
}

public struct GridSelectConfiguration {
    /// A type-erased content of a `Card`.
    public struct Label: View {
        init(content: some View) {
            body = AnyView(content)
        }

        public var body: AnyView
    }

    let label: GridSelectConfiguration.Label
}

public struct AnyGridSelectStyle: GridSelectStyle {
    public var selectionStyle: GridSelectSelectionStyle
    public var unselectionStyle: GridSelectUnselectionStyle
    public var icon: GridSelectSelectionIconStyle

    private var _makeBody: @Sendable (Configuration) -> AnyView

    public init(
        selectionStyle: GridSelectSelectionStyle,
        unselectionStyle: GridSelectUnselectionStyle,
        icon: GridSelectSelectionIconStyle,
        style: some GridSelectStyle
    ) {
        self.selectionStyle = selectionStyle
        self.unselectionStyle = unselectionStyle
        self.icon = icon
        _makeBody = { configuration in
            AnyView(style.makeBody(configuration: configuration))
        }
    }

    public func makeBody(configuration: Configuration) -> some View {
        _makeBody(configuration)
    }
}

public extension EnvironmentValues {
    @Entry var gridSelectStyle: AnyGridSelectStyle = .init(
        selectionStyle: .accentSurface,
        unselectionStyle: .surface,
        icon: .none,
        style: IslandGridSelectStyle()
    )
}

public extension View {
    func gridSelectStyle(_ style: some GridSelectStyle) -> some View {
        environment(\.gridSelectStyle, AnyGridSelectStyle(
            selectionStyle: style.selectionStyle,
            unselectionStyle: style.unselectionStyle,
            icon: style.icon,
            style: style
        ))
    }
}

// MARK: - Deprecated

@available(*, deprecated, renamed: "GridSelectSelectionIconStyle")
public typealias GridSelectSeletionIconStyle = GridSelectSelectionIconStyle

@available(*, deprecated, renamed: "GridSelectSelectionStyle")
public typealias GridSelectSeletionStyle = GridSelectSelectionStyle

@available(*, deprecated, renamed: "GridSelectUnselectionStyle")
public typealias GridSelectUnseletionStyle = GridSelectUnselectionStyle
