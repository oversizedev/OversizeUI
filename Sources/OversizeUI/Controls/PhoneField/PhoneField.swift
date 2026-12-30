//
// Copyright © 2023 Alexander Romanov
// PhoneField.swift, created on 05.03.2023
//

import SwiftUI

#if os(iOS)
@available(iOS 15.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
public struct PhoneField: View {
    @Binding private var phone: String

    private let label: String?
    private let prompt: String
    private let message: FieldMessage?

    public init(
        _ label: String,
        phone: Binding<String>,
        prompt: String = "+1 (000) 000 0000",
        message: FieldMessage? = nil
    ) {
        self.label = label
        _phone = phone
        self.prompt = prompt
        self.message = message
    }

    @available(*, deprecated, message: "Use PhoneField(_:phone:prompt:message:), which draws the label and the message")
    public init(_ phone: Binding<String>) {
        label = nil
        _phone = phone
        prompt = "+1 (000) 000 0000"
        message = nil
    }

    public var body: some View {
        field
            .keyboardType(.phonePad)
            .textContentType(.telephoneNumber)
    }

    @ViewBuilder
    private var field: some View {
        if let label {
            InputField(label, text: $phone, prompt: prompt, message: message)
        } else {
            TextField(prompt, text: $phone)
        }
    }
}

// MARK: - Previews

@available(iOS 15.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
private struct PhoneFieldPreview: View {
    @State private var phone = ""

    var body: some View {
        PhoneField("Phone", phone: $phone)
            .padding()
    }
}

@available(iOS 15.0, *)
@available(macOS, unavailable)
@available(watchOS, unavailable)
@available(tvOS, unavailable)
#Preview {
    PhoneFieldPreview()
}
#endif
