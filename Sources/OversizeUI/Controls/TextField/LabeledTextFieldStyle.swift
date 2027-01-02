//
// Copyright © 2021 Alexander Romanov
// TextField.swift, created on 07.06.2020
//

import SwiftUI

// swiftlint:disable identifier_name
@available(iOS 15.0, macOS 14, tvOS 15.0, watchOS 9.0, *)
public struct LabeledTextFieldStyle: TextFieldStyle {
    @Environment(\.fieldLabelPosition) private var fieldPlaceholderPosition: FieldLabelPosition
    @Environment(\.platform) private var platform: Platform
    @Environment(\.isLoading) private var isLoading: Bool
    @FocusState private var isFocused: Bool
    @Binding private var text: String
    private let placeholder: String
    private let trailingInset: CGFloat

    public init(placeholder: String, text: Binding<String>) {
        self.init(placeholder: placeholder, text: text, trailingInset: .zero)
    }

    init(placeholder: String, text: Binding<String>, trailingInset: CGFloat) {
        self.placeholder = placeholder
        self.trailingInset = trailingInset
        _text = text
    }

    public func _body(configuration: TextField<Self._Label>) -> some View {
        VStack(alignment: .leading, spacing: platform == .macOS ? .xxxSmall : .xSmall) {
            if fieldPlaceholderPosition == .adjacent {
                Text(placeholder)
                    .subheadline(.medium)
                    .foregroundColor(platform == .macOS ? .onSurfaceSecondary : .onSurfacePrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .offset(x: platform == .macOS ? 4 : 0)
            }
            ZStack(alignment: .leading) {
                labelTextView
                configuration
                    .textInputHeadline()
                    .foregroundColor(.onSurfacePrimary)
                    .padding(.trailing, trailingInset)
                    .padding(padding)
                    .offset(y: fieldOffset)
                    .focused($isFocused)
                    #if os(macOS)
                    .if(fieldPlaceholderPosition == .adjacent, then: {
                        $0.textFieldStyle(.roundedBorder).controlSize(.large)
                    }, else: {
                        $0.textFieldStyle(.plain)
                    })
                    #endif
                    .redacted(reason: isLoading ? .placeholder : [])
            }
            .background(fieldBackground)
        }
        .animation(.easeIn(duration: 0.10), value: text)
    }

    private var padding: SwiftUI.EdgeInsets {
        switch fieldPlaceholderPosition {
        case .default:
            #if os(macOS)
            .init(.xxSmall)
            #else
            .init(.small)
            #endif
        case .overInput:
            #if os(macOS)
            .init(.xSmall)
            #else
            .init(
                top: .xxxSmall + .small,
                leading: .small,
                bottom: .xxxSmall + .small,
                trailing: .small
            )
            #endif
        case .adjacent:
            #if os(macOS)
            .init(.zero)
            #else
            .init(.small)
            #endif
        }
    }

    @ViewBuilder
    private var fieldBackground: some View {
        if platform != .macOS || fieldPlaceholderPosition != .adjacent {
            FieldBackground(
                fill: isFocused ? .surfacePrimary : .surfaceSecondary,
                radius: platform == .macOS ? .xxSmall : .xSmall,
                isFocused: isFocused
            )
        }
    }

    private var fieldOffset: CGFloat {
        switch fieldPlaceholderPosition {
        case .default, .adjacent:
            .zero
        case .overInput:
            #if os(macOS)
            text.isEmpty && !isFocused ? -2 : text.isEmpty ? 0 : isFocused ? 9 : 7
            #else
            text.isEmpty ? 0 : 10
            #endif
        }
    }

    @ViewBuilder
    private var labelTextView: some View {
        switch fieldPlaceholderPosition {
        case .default:
            if isFocused {
                Text(placeholder)
                    .subheadline()
                    .onSurfaceTertiary()
                    .opacity(0.7)
                    #if os(macOS)
                    .padding(.xSmall)
                    #else
                    .padding(.small)
                    #endif
            }
        case .adjacent:
            EmptyView()
        case .overInput:
            Text(placeholder)
                .font(text.isEmpty ? .headline : .subheadline)
                .fontWeight(text.isEmpty ? .medium : .semibold)
                .onSurfaceTertiary()
                #if os(macOS)
                .padding(.xSmall)
                .offset(y: text.isEmpty ? 0 : -10)
                #else
                .padding(.small)
                .offset(y: text.isEmpty ? 0 : -13)
                #endif
                .opacity(text.isEmpty ? 0 : 1)
        }
    }
}

@available(iOS 15.0, macOS 14, tvOS 15.0, watchOS 9.0, *)
public extension TextFieldStyle where Self == LabeledTextFieldStyle {
    static var `default`: LabeledTextFieldStyle {
        LabeledTextFieldStyle(placeholder: "", text: .constant(""))
    }

    @available(*, deprecated, message: "Use InputField(_:text:prompt:message:)")
    static func placeholder(_ placeholder: String, text: Binding<String> = .constant("")) -> LabeledTextFieldStyle {
        LabeledTextFieldStyle(placeholder: placeholder, text: text)
    }
}
