//
// Copyright © 2027 Alexander Romanov
// FieldEditorDemo.swift, created on 01.01.2027
//

import OversizeUI
import SwiftUI

struct FieldEditorDemo: View {
    @State private var name = "Alexander"
    @State private var draft = ""
    @State private var isPresented = false

    var body: some View {
        DemoScreen("FieldEditor") {
            DemoSectionView("Field editor", style: .rows) {
                Row("Name", subtitle: name)
                    .accessibilityIdentifier("nameRow")

                Button("Edit name") {
                    draft = name
                    isPresented = true
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("editNameButton")
                .demoContentMargins()
            }
        }
        .sheet(isPresented: $isPresented) {
            NavigationStack {
                FieldEditor("Your name", placeholder: "Name", text: $draft, helperText: "Shown on your profile") {
                    Button("Save") {
                        name = draft
                        isPresented = false
                    }
                    .accessibilityIdentifier("saveNameButton")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        FieldEditorDemo()
    }
}
