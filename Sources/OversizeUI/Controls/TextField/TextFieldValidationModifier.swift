//
// Copyright © 2021 Alexander Romanov
// TextFieldValidationModifier.swift, created on 02.02.2023
//

import SwiftUI

@available(*, deprecated, message: "Pass message: .error(_:) to the field")
public struct TextFieldValidationModifier: ViewModifier {
    @Environment(\.theme) private var theme: ThemeSettings
    @Binding public var validation: Validation
    public init(validation: Binding<Validation>) {
        _validation = validation
    }

    public func body(content: Content) -> some View {
        VStack(alignment: .leading) {
            content

            switch validation {
            case .success:
                EmptyView()
            case let .failure(message):
                Text(message)
                    .subheadline(.semibold)
                    .foregroundColor(.error)
            }
        }
    }
}

@available(*, deprecated, message: "Pass message: .error(_:) to the field")
public extension View {
    func validationHelper(_ validation: Binding<Validation>) -> some View {
        modifier(TextFieldValidationModifier(validation: validation))
    }
}
