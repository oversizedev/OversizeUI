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
    @State private var isInvalid = false
    @FocusState private var focusedField: Field?

    var body: some View {
        DemoScreen {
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
                    message: isInvalid ? .error("Invalid email") : .helper("Enter a valid email")
                )
                .focused($focusedField, equals: .email)
                .accessibilityIdentifier("emailField")

                Button("Toggle error") {
                    isInvalid.toggle()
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

            DemoSectionView("Secure") {
                InputField("Password", text: $password, isSecure: true)
                    .accessibilityIdentifier("passwordField")
            }

            DemoSectionView("Slots") {
                InputField("Search", text: $name) {
                    Image.Base.search.icon()
                }

                InputField("Weight", text: $name, trailing: {
                    Text("kg")
                })
            }

            DemoSectionView("Native TextField") {
                TextField("Name", text: $name)
                    .textFieldStyle(.default)
            }
        }
    }
}

#Preview {
    NavigationStack {
        TextFieldDemo()
    }
}
