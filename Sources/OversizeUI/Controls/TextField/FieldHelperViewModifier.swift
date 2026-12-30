//
// Copyright © 2021 Alexander Romanov
// FieldHelperModifier.swift, created on 02.02.2023
//

import SwiftUI

@available(*, deprecated, message: "Use FieldMessage")
public enum FieldHelperStyle {
    case none
    case helperText
    case errorText
    case successText

    @available(*, deprecated, renamed: "successText")
    public static var sussesText: FieldHelperStyle {
        .successText
    }
}

@available(*, deprecated, message: "Pass message: to the field")
public struct FieldHelperViewModifier: ViewModifier {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.platform) private var platform: Platform
    @Binding public var helperText: String
    @Binding public var helperStyle: FieldHelperStyle
    public init(helperText: Binding<String>, helperStyle: Binding<FieldHelperStyle>) {
        _helperText = helperText
        _helperStyle = helperStyle
    }

    public func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: platform == .macOS ? .xxxSmall : .xSmall) {
            content
            if helperText.isEmpty == false, helperStyle != .none {
                Text(helperText)
                    .subheadline(.medium)
                    .foregroundColor(helperForegroundColor)
                    .offset(x: platform == .macOS ? 4 : 0)
            }
        }
        .animation(.easeIn(duration: 0.15), value: helperStyle)
    }

    private var helperForegroundColor: Color {
        switch helperStyle {
        case .helperText:
            Color.onSurfaceSecondary
        case .errorText:
            Color.error
        case .successText:
            Color.success
        case .none:
            Color.clear
        }
    }
}

@available(*, deprecated, message: "Pass message: to the field")
public extension View {
    func fieldHelper(_ text: Binding<String>, style: Binding<FieldHelperStyle>) -> some View {
        modifier(FieldHelperViewModifier(helperText: text, helperStyle: style))
    }
}
