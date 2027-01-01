//
// Copyright © 2023 Alexander Romanov
// URLField.swift
//

import SwiftUI

#if os(iOS) || os(macOS)
@available(iOS 15.0, *)
@available(macOS 14.0, *)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
public struct URLField: View {
    @Binding private var url: URL?
    @State private var urlString: String = ""
    @State private var isInvalid = false
    @FocusState private var isFocused: Bool
    private let title: String
    private let prompt: String?
    private let message: FieldMessage?
    private let onTextChange: ((String) -> Void)?

    public init(
        _ label: String,
        url: Binding<URL?>,
        prompt: String,
        message: FieldMessage? = nil,
        onTextChange: ((String) -> Void)? = nil
    ) {
        title = label
        _url = url
        _urlString = .init(initialValue: url.wrappedValue?.absoluteString ?? "")
        self.prompt = prompt
        self.message = message
        self.onTextChange = onTextChange
    }

    @available(*, deprecated, message: "Use URLField(_:url:prompt:message:onTextChange:), which draws the label and the message")
    public init(_ title: String = "URL", url: Binding<URL?>, onTextChange: ((String) -> Void)? = nil) {
        self.title = title
        prompt = nil
        message = nil
        _url = url
        _urlString = .init(initialValue: url.wrappedValue?.absoluteString ?? "")
        self.onTextChange = onTextChange
    }

    public var body: some View {
        field
            .focused($isFocused)
            .onSubmit(validateURL)
            .onChange(of: isFocused) { _, newValue in
                if newValue {
                    isInvalid = false
                } else {
                    validateURL()
                }
            }
            #if os(iOS)
            .keyboardType(.URL)
            .textInputAutocapitalization(.never)
            #endif
            .textContentType(.URL)
            .autocorrectionDisabled()
            .onChange(of: url) { _, newValue in
                if let newValue {
                    isInvalid = false
                    if newValue.absoluteString != urlString {
                        urlString = newValue.absoluteString
                    }
                } else if !isInvalid {
                    urlString = ""
                }
            }
    }

    @ViewBuilder
    private var field: some View {
        if let prompt {
            InputField(title, text: input, prompt: prompt, message: currentMessage)
        } else {
            FieldContainer(message: currentMessage) {
                TextField(title, text: input)
            }
        }
    }

    private var currentMessage: FieldMessage? {
        isInvalid ? .error(Strings.invalidURL) : message
    }

    private var input: Binding<String> {
        Binding(
            get: { urlString },
            set: { newValue in
                urlString = newValue
                onTextChange?(newValue)
            }
        )
    }

    private func validateURL() {
        let trimmed = urlString.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmed.isEmpty {
            isInvalid = false
            url = nil
            return
        }

        #if os(iOS)
        if let validURL = URL(string: trimmed), UIApplication.shared.canOpenURL(validURL) {
            isInvalid = false
            url = validURL
        } else {
            isInvalid = true
            url = nil
        }
        #else
        if let validURL = URL(string: trimmed) {
            isInvalid = false
            url = validURL
        } else {
            isInvalid = true
            url = nil
        }
        #endif
    }
}

// MARK: - Previews

@available(iOS 15.0, *)
@available(macOS 14.0, *)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
private struct URLFieldPreview: View {
    @State private var url: URL?

    var body: some View {
        URLField("Website", url: $url, prompt: "https://example.com")
            .padding()
    }
}

@available(iOS 15.0, *)
@available(macOS 14.0, *)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
#Preview {
    URLFieldPreview()
}
#endif
