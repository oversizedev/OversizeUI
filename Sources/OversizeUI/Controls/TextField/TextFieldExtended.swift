//
// Copyright © 2021 Alexander Romanov
// TextFieldExtended.swift, created on 07.06.2020
//

import Combine
import SwiftUI

public enum TextFieldPlaceholderPosition {
    case none
    case overField
    case insideField
    case standard
}

public struct TextFieldExtended: View {
    @Environment(\.theme) private var theme: ThemeSettings

    public var placeholder: String
    @Binding public var text: String
    @Binding public var helperText: String
    @Binding public var helperStyle: FieldHelperStyle
    public var placeholderPosition: TextFieldPlaceholderPosition

    public var leadingImage: Image?
    public var trailingImage: Image?

    public var secure: Bool
    @State private var focused: Bool = false

    public init(
        _ placeholder: String,
        text: Binding<String>,
        helperText: Binding<String> = .constant(""),
        helperStyle: Binding<FieldHelperStyle> = .constant(.none),
        leadingImage: Image? = nil,
        trailingImage: Image? = nil,
        placeholderPosition: TextFieldPlaceholderPosition = .overField,
        secure: Bool = false
    ) {
        self.placeholder = placeholder
        _text = text
        _helperText = helperText
        _helperStyle = helperStyle
        self.leadingImage = leadingImage
        self.trailingImage = trailingImage
        self.placeholderPosition = placeholderPosition
        self.secure = secure
    }

    public var body: some View {
        VStack(alignment: .leading) {
            if placeholderPosition == .overField {
                HStack {
                    Text(placeholder)
                        .subheadline()
                    Spacer()
                }
            }

            VStack(spacing: 0) {
                if placeholderPosition == .insideField {
                    HStack {
                        Text(placeholder)
                            .subheadline()
                            .foregroundColor(.onSurfacePrimary)
                        Spacer()
                    }
                    .padding(.bottom, .xxSmall)
                }

                HStack {
                    if let leadingImage {
                        leadingImage.icon()
                    }

                    if secure {
                        SecureField(placeholderPosition == .standard ? placeholder : "", text: $text)
                    } else {
                        TextField(
                            placeholderPosition == .standard ? placeholder : "",
                            text: $text,
                            onEditingChanged: { focused in
                                self.focused = focused
                            }
                        )
                        .headline()
                        .foregroundColor(.onSurfacePrimary)
                    }

                    if let trailingImage {
                        trailingImage.icon()
                    }

                    if helperStyle == .errorText {
                        Icon(Image.Base.Exclamationmark.circle)
                            .iconColor(Color.error)
                            .iconSize(custom: 20)
                    }

                    if helperStyle == .successText {
                        Icon(Image.Base.check)
                            .iconColor(Color.success)
                            .iconSize(custom: 20)
                    }
                }

            }.padding()
                .overlay(
                    RoundedRectangle(cornerRadius: .medium, style: .continuous)
                        .stroke(focused ? Color.accent : Color.surfacePrimary, lineWidth: 4)

                ).background(RoundedRectangle(cornerRadius: .medium, style: .continuous)
                    .fill(focused ? Color.surfacePrimary : Color.surfaceSecondary))
                .cornerRadius(.xSmall)

            if helperText != "" {
                if helperStyle == .helperText {
                    Text(helperText)
                        .subheadline()
                        .foregroundColor(.onSurfaceSecondary)
                } else if helperStyle == .errorText {
                    Text(helperText)
                        .subheadline()
                        .foregroundColor(.error)
                } else if helperStyle == .successText {
                    Text(helperText)
                        .subheadline()
                        .foregroundColor(.success)
                }
            }
        }
    }
}

// swiftlint:disable all
#Preview {
    ScrollView {
        VStack(spacing: 24) {
            TextFieldExtended("Text", text: .constant("Text"))

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.helperText), leadingImage: Image.Base.calendar)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.helperText), leadingImage: Image.Base.calendar)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.errorText), leadingImage: Image.Base.calendar)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.successText), leadingImage: Image.Base.calendar)

            TextFieldExtended("Text", text: .constant("Текст"), placeholderPosition: .insideField)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.helperText), leadingImage: Image.Base.calendar, placeholderPosition: .insideField)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.helperText), leadingImage: Image.Base.calendar, placeholderPosition: .insideField)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.errorText), leadingImage: Image.Base.calendar, placeholderPosition: .insideField)

            TextFieldExtended("Text", text: .constant("Text"), helperText: .constant("Helper"), helperStyle: .constant(.successText), leadingImage: Image.Base.calendar, placeholderPosition: .insideField)

        }.padding()
    }
}
