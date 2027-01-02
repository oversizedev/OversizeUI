//
// Copyright © 2021 Alexander Romanov
// TextFieldDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct TextFieldDemo: View {
    private enum Field {
        case name
        case email
    }

    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var longText = "A very long value that does not fit into the width of a single line"
    @State private var message: FieldMessage = .helper("Enter a valid email")
    @FocusState private var focusedField: Field?

    var body: some View {
        DemoScreen("TextField") {
            DemoSectionView("Default") {
                InputField("Name", text: $name)
                    .focused($focusedField, equals: .name)
                    .submitLabel(.next)
                    .onSubmit {
                        focusedField = .email
                    }
                    .accessibilityIdentifier("nameField")
            }

            DemoSectionView("Message") {
                InputField(
                    "Email",
                    text: $email,
                    message: message
                )
                .focused($focusedField, equals: .email)
                .accessibilityIdentifier("emailField")

                Button("Next message") {
                    message = nextMessage
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("toggleHelperButton")
            }

            DemoSectionView("Label position") {
                InputField("Adjacent", text: $name, prompt: "Enter your name")
                    .fieldLabelPosition(.adjacent)

                InputField("Over input", text: $name, prompt: "Enter your name")
                    .fieldLabelPosition(.overInput)
            }

            DemoSectionView("Long content") {
                InputField("A very long label that does not fit into a single line", text: $longText)
                    .fieldLabelPosition(.adjacent)

                InputField(
                    "A very long label that does not fit into a single line",
                    text: $longText,
                    message: .helper("A very long message that explains the field and wraps to the next line")
                )
                .fieldLabelPosition(.overInput)
            }

            DemoSectionView("Field position") {
                VStack(spacing: .xxxSmall) {
                    InputField("Top", text: $name)
                        .fieldPosition(.top)

                    InputField("Center", text: $name)
                        .fieldPosition(.center)

                    InputField("Bottom", text: $name)
                        .fieldPosition(.bottom)
                }
            }

            DemoSectionView("Secure") {
                InputField("Password", text: $password, isSecure: true)
                    .accessibilityIdentifier("passwordField")
            }

            DemoSectionView("Slots") {
                InputField("Search", text: $name) {
                    Image.Base.search.icon()
                        .accessibilityIdentifier("searchIcon")
                }
                .accessibilityIdentifier("searchField")

                InputField("Weight", text: $name, trailing: {
                    Text("kg")
                })
                .accessibilityIdentifier("weightField")
            }

            DemoSectionView("Native TextField") {
                TextField("Name", text: $name)
                    .textFieldStyle(.default)
            }
        }
    }

    private var nextMessage: FieldMessage {
        switch message {
        case .helper:
            .error("Invalid email")
        case .error:
            .success("Email confirmed")
        case .success:
            .helper("Enter a valid email")
        }
    }
}

#Preview {
    NavigationStack {
        TextFieldDemo()
    }
}
