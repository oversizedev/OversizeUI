//
// Copyright © 2026 Alexander Romanov
// InputField.swift, created on 31.12.2026
//

import SwiftUI

public struct InputField<Leading: View, Trailing: View>: View {
    @Environment(\.fieldLabelPosition) private var labelPosition: FieldLabelPosition
    @Environment(\.platform) private var platform: Platform
    @Environment(\.isLoading) private var isLoading: Bool
    @FocusState private var focusedInput: FocusedInput?
    @State private var isRevealed = false
    @State private var restoresSecureText = false
    @ScaledMetric(relativeTo: .headline) private var textScale: CGFloat = 1

    @Binding private var text: String
    private let label: String
    private let prompt: String?
    private let message: FieldMessage?
    private let isSecure: Bool
    private let leading: Leading
    private let trailing: Trailing

    public init(
        _ label: String,
        text: Binding<String>,
        prompt: String? = nil,
        message: FieldMessage? = nil,
        isSecure: Bool = false,
        @ViewBuilder leading: () -> Leading,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.label = label
        _text = text
        self.prompt = prompt
        self.message = message
        self.isSecure = isSecure
        self.leading = leading()
        self.trailing = trailing()
    }

    public var body: some View {
        FieldContainer(labelPosition == .adjacent ? label : nil, message: message) {
            HStack(spacing: .xSmall) {
                leading

                ZStack(alignment: .leading) {
                    if labelPosition == .overInput {
                        floatingLabel
                    }

                    styledInput
                        .textInputHeadline()
                        .foregroundStyle(Color.onSurfacePrimary)
                        .offset(y: inputOffset)
                        .redacted(reason: isLoading ? .placeholder : [])
                }

                if isSecure {
                    revealButton
                }

                trailing
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
            .background {
                FieldBackground(
                    fill: isFocused ? .surfacePrimary : .surfaceSecondary,
                    radius: platform == .macOS ? .xxSmall : .xSmall,
                    isFocused: isFocused
                )
                .opacity(isNativeStyle ? 0 : 1)
                #if os(iOS) || os(macOS) || os(visionOS)
                .onTapGesture {
                    focusedInput = currentInput
                }
                #endif
            }
            .animation(.easeIn(duration: 0.10), value: isLabelFloating)
            .task(id: isRevealed) {
                await restoreFocus()
            }
            #if os(iOS) || os(visionOS)
            .onReceive(NotificationCenter.default.publisher(for: UITextField.textDidBeginEditingNotification)) { notification in
                guard let textField = notification.object as? UITextField else { return }
                restoreSecureText(in: textField)
                revealContainer(of: textField)
            }
            #endif
        }
    }

    private func restoreFocus() async {
        guard isFocused, focusedInput != currentInput else { return }
        focusedInput = currentInput
        #if os(macOS)
        do {
            try await Task.sleep(for: .milliseconds(50))
        } catch {
            return
        }
        (NSApp.keyWindow?.firstResponder as? NSTextView)?.moveToEndOfDocument(nil)
        #endif
    }

    #if os(iOS) || os(visionOS)
    private func restoreSecureText(in textField: UITextField) {
        guard restoresSecureText, textField.isSecureTextEntry, textField.text == text else { return }
        restoresSecureText = false
        let current = text
        textField.text = ""
        textField.insertText(current)
    }

    private func revealContainer(of textField: UITextField) {
        Task {
            do {
                try await Task.sleep(for: .milliseconds(400))
            } catch {
                return
            }
            guard isFocused, textField.isFirstResponder else { return }
            textField.scrollIntoVisibleArea(textField.bounds, margin: verticalPadding + .xSmall)
        }
    }
    #endif

    @ViewBuilder
    private var styledInput: some View {
        #if os(macOS)
        if isNativeStyle {
            input
                .textFieldStyle(.roundedBorder)
                .controlSize(.large)
                .overlay {
                    if message?.isError == true {
                        FieldBackground(fill: .clear, radius: .xxSmall)
                            .allowsHitTesting(false)
                    }
                }
        } else {
            input
                .textFieldStyle(.plain)
        }
        #else
        input
            .textFieldStyle(.plain)
        #endif
    }

    @ViewBuilder
    private var input: some View {
        if isSecure {
            ZStack {
                SecureField(label, text: $text, prompt: promptText)
                    .focused($focusedInput, equals: .secure)
                    .disabled(isRevealed && focusedInput != .secure)
                    .modifier(InputVisibility(isVisible: !isRevealed))

                if isRevealed || focusedInput == .plain {
                    plainInput
                        .modifier(InputVisibility(isVisible: isRevealed))
                }
            }
        } else {
            plainInput
        }
    }

    private var plainInput: some View {
        TextField(label, text: $text, prompt: promptText)
            .focused($focusedInput, equals: .plain)
    }

    private var promptText: Text {
        #if os(macOS)
        Text(prompt ?? label)
            .foregroundStyle(Color.onSurfaceTertiary)
        #else
        Text(prompt ?? label)
        #endif
    }

    private var isFocused: Bool {
        focusedInput != nil
    }

    private var currentInput: FocusedInput {
        isSecure && !isRevealed ? .secure : .plain
    }

    private var isNativeStyle: Bool {
        platform == .macOS && labelPosition == .adjacent
    }

    private var isLabelFloating: Bool {
        prompt != nil || !text.isEmpty
    }

    private var floatingLabel: some View {
        Text(label)
            .font(isLabelFloating ? .subheadline : .headline)
            .fontWeight(isLabelFloating ? .semibold : .medium)
            .onSurfaceTertiary()
            .lineLimit(1)
            .offset(y: isLabelFloating ? labelOffset : .zero)
            .opacity(isLabelFloating ? 1 : 0)
            .accessibilityHidden(true)
            .allowsHitTesting(false)
    }

    private var revealButton: some View {
        Button {
            restoresSecureText = isRevealed && isFocused && !text.isEmpty
            isRevealed.toggle()
        } label: {
            (isRevealed ? Image.Base.Eye.slash : Image.Base.eye)
                .icon(.onSurfaceSecondary)
                .contentShape(Rectangle().inset(by: -.xSmall))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(isRevealed ? Strings.hidePassword : Strings.showPassword)
    }

    private var inputOffset: CGFloat {
        guard labelPosition == .overInput, isLabelFloating else { return .zero }
        return (platform == .macOS ? 7 : 10) * textScale
    }

    private var labelOffset: CGFloat {
        (platform == .macOS ? -10 : -13) * textScale
    }

    private var scaledInset: CGFloat {
        max(textScale - 1, .zero) * 12
    }

    private var horizontalPadding: CGFloat {
        guard platform == .macOS else { return .small }
        guard !isNativeStyle else { return .zero }
        return labelPosition == .overInput ? .xSmall : .xxSmall
    }

    private var verticalPadding: CGFloat {
        switch (platform, labelPosition) {
        case (.macOS, .overInput):
            .xSmall + scaledInset
        case (.macOS, .adjacent):
            .zero
        case (.macOS, _):
            .xxSmall
        case (_, .overInput):
            .xxxSmall + .small + scaledInset
        default:
            .small
        }
    }
}

private enum FocusedInput {
    case plain, secure
}

private struct InputVisibility: ViewModifier {
    let isVisible: Bool

    func body(content: Content) -> some View {
        content
            .opacity(isVisible ? 1 : 0)
            .allowsHitTesting(isVisible)
            .accessibilityHidden(!isVisible)
    }
}

// MARK: - Slots

public extension InputField where Leading == EmptyView, Trailing == EmptyView {
    init(
        _ label: String,
        text: Binding<String>,
        prompt: String? = nil,
        message: FieldMessage? = nil,
        isSecure: Bool = false
    ) {
        self.init(
            label,
            text: text,
            prompt: prompt,
            message: message,
            isSecure: isSecure,
            leading: { EmptyView() },
            trailing: { EmptyView() }
        )
    }
}

public extension InputField where Trailing == EmptyView {
    init(
        _ label: String,
        text: Binding<String>,
        prompt: String? = nil,
        message: FieldMessage? = nil,
        isSecure: Bool = false,
        @ViewBuilder leading: () -> Leading
    ) {
        self.init(
            label,
            text: text,
            prompt: prompt,
            message: message,
            isSecure: isSecure,
            leading: leading,
            trailing: { EmptyView() }
        )
    }
}

public extension InputField where Leading == EmptyView {
    @_disfavoredOverload
    init(
        _ label: String,
        text: Binding<String>,
        prompt: String? = nil,
        message: FieldMessage? = nil,
        isSecure: Bool = false,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.init(
            label,
            text: text,
            prompt: prompt,
            message: message,
            isSecure: isSecure,
            leading: { EmptyView() },
            trailing: trailing
        )
    }
}

// MARK: - Previews

#Preview("Label position") {
    @Previewable @State var name = "Alexander"
    @Previewable @State var empty = ""

    VStack(spacing: .small) {
        ForEach([FieldLabelPosition.default, .adjacent, .overInput], id: \.self) { position in
            InputField("Name", text: $name)
                .fieldLabelPosition(position)

            InputField("Name", text: $empty, prompt: "Enter your name")
                .fieldLabelPosition(position)
        }
    }
    .padding()
}

#Preview("Message and slots") {
    @Previewable @State var email = "mail"
    @Previewable @State var password = "password"

    VStack(spacing: .small) {
        InputField("Email", text: $email, message: .error("Invalid email"))

        InputField("Password", text: $password, message: .success("Strong"), isSecure: true)

        InputField("Search", text: $email) {
            Image.Base.search.icon()
        }

        InputField("Weight", text: $email, trailing: {
            Text("kg")
        })
    }
    .padding()
}
