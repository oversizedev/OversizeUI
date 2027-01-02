//
// Copyright © 2021 Alexander Romanov
// TextEditorPlaceholderViewModifier.swift, created on 20.02.2023
//

import SwiftUI

@available(tvOS, unavailable)
@available(watchOS, unavailable)
public struct TextEditorPlaceholderViewModifier: ViewModifier {
    @Environment(\.fieldLabelPosition) private var fieldPlaceholderPosition: FieldLabelPosition
    @Binding private var text: String
    private let placeholder: String
    @FocusState var isFocused: Bool

    public init(placeholder: String, text: Binding<String>) {
        self.placeholder = placeholder
        _text = text
    }

    public func body(content: Content) -> some View {
        VStack(alignment: .leading, spacing: .xSmall) {
            if fieldPlaceholderPosition == .adjacent {
                HStack {
                    Text(placeholder)
                        .subheadline(.medium)
                        .foregroundColor(.onSurfacePrimary)
                    Spacer()
                }
            }

            content
                .padding(padding)
                .headline(.medium)
                .onSurfacePrimary()
                .background {
                    FieldBackground(
                        fill: isFocused ? .surfacePrimary : .surfaceSecondary,
                        radius: fieldRadius,
                        isFocused: isFocused
                    )
                    .overlay(alignment: .topLeading) {
                        labelTextView
                    }
                }
                .frame(minHeight: .xxxLarge)
                .focused($isFocused)
                .scrollContentBackground(.hidden)
                .accessibilityLabel(placeholder)
                .animation(.easeIn(duration: 0.15), value: text)
                #if os(iOS) || os(visionOS)
                .onReceive(NotificationCenter.default.publisher(for: UITextView.textDidChangeNotification)) { notification in
                    guard let textView = notification.object as? UITextView else { return }
                    revealCaret(in: textView)
                }
                #endif
        }
    }

    #if os(iOS) || os(visionOS)
    private func revealCaret(in textView: UITextView) {
        guard isFocused, textView.isFirstResponder else { return }
        Task {
            do {
                try await Task.sleep(for: .milliseconds(50))
            } catch {
                return
            }
            guard let position = textView.selectedTextRange?.end else { return }
            textView.scrollIntoVisibleArea(textView.caretRect(for: position), margin: .medium)
        }
    }
    #endif

    private var fieldRadius: CGFloat {
        #if os(macOS)
        return .xxxSmall
        #else
        return .xSmall
        #endif
    }

    var padding: SwiftUI.EdgeInsets {
        switch fieldPlaceholderPosition {
        case .default, .adjacent:
            #if os(macOS)
            return .init(
                top: 10,
                leading: .xSmall,
                bottom: 10,
                trailing: .xSmall
            )
            #else
            return .init(
                top: 10,
                leading: .xSmall,
                bottom: 10,
                trailing: .xSmall
            )
            #endif
        case .overInput:
            #if os(macOS)
            return .init(
                top: text.isEmpty ? 13 : 22,
                leading: .xxSmall,
                bottom: 10,
                trailing: .xxSmall
            )
            #else
            return .init(
                top: text.isEmpty ? 8 : 22,
                leading: .xSmall,
                bottom: 10,
                trailing: .xSmall
            )

            #endif
        }
    }

    private var defaultPlaceholderPadding: SwiftUI.EdgeInsets {
        #if os(macOS)
        return .init(
            top: padding.top,
            leading: padding.leading + 5,
            bottom: padding.bottom,
            trailing: padding.trailing
        )
        #else
        return .init(
            top: padding.top + 8,
            leading: padding.leading + 5,
            bottom: padding.bottom,
            trailing: padding.trailing
        )
        #endif
    }

    var labelPadding: SwiftUI.EdgeInsets {
        switch fieldPlaceholderPosition {
        case .default, .adjacent:
            return .init(.xSmall)
        case .overInput:
            #if os(macOS)
            return .init(.xSmall)
            #else
            return .init(.small)
            #endif
        }
    }

    @ViewBuilder
    var labelTextView: some View {
        switch fieldPlaceholderPosition {
        case .default:
            if text.isEmpty {
                Text(placeholder)
                    .headline(.medium)
                    .onSurfaceTertiary()
                    .opacity(0.7)
                    .padding(defaultPlaceholderPadding)
            }
        case .adjacent:
            EmptyView()
        case .overInput:
            Text(placeholder)
                .font(text.isEmpty ? .headline : .subheadline)
                .fontWeight(text.isEmpty ? .medium : .semibold)
                .onSurfaceTertiary()
                .opacity(0.7)
                .padding(labelPadding)
                .offset(y: text.isEmpty ? 0 : -6)
        }
    }
}

public extension View {
    @available(tvOS, unavailable)
    @available(watchOS, unavailable)
    func textEditorPlaceholder(_ placeholder: String, text: Binding<String>) -> some View {
        modifier(TextEditorPlaceholderViewModifier(placeholder: placeholder, text: text))
    }
}

@available(tvOS, unavailable)
@available(watchOS, unavailable)
#Preview {
    VStack {
        TextEditor(text: .constant(""))
            .textEditorPlaceholder("Complaint", text: .constant("Text"))
            .fieldLabelPosition(.overInput)

        TextEditor(text: .constant(""))
            .textEditorPlaceholder("Complaint", text: .constant(""))
            .fieldLabelPosition(.overInput)
            .fieldPosition(.top)

        TextEditor(text: .constant("Text"))
            .textEditorPlaceholder("Complaint", text: .constant("Text"))
            .fieldLabelPosition(.overInput)
            .fieldPosition(.bottom)

        Spacer()
    }
    .padding()
    .background(Color.backgroundTertiary)
}
