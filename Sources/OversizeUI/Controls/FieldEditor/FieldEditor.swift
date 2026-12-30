//
// Copyright © 2026 Alexander Romanov
// FieldEditor.swift, created on 27.12.2026
//

import SwiftUI

public struct FieldEditor<Action: View>: View {
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isFocused: Bool
    @Binding private var text: String

    private let label: String
    private let placeholder: String
    private let helperText: String?
    private let leadingImage: Image?
    private let trailingImage: Image?
    private let action: Action

    public init(
        _ label: String,
        placeholder: String,
        text: Binding<String>,
        helperText: String? = nil,
        leadingImage: Image? = nil,
        trailingImage: Image? = nil,
        @ViewBuilder action: () -> Action
    ) {
        self.label = label
        self.placeholder = placeholder
        _text = text
        self.helperText = helperText
        self.leadingImage = leadingImage
        self.trailingImage = trailingImage
        self.action = action()
    }

    public var body: some View {
        VStack {
            HStack {
                leadingImage

                TextField(placeholder, text: $text)
                    .largeTitle()
                    .foregroundStyle(Color.onSurfacePrimary)
                    .multilineTextAlignment(.center)
                    .focused($isFocused)

                trailingImage
            }
            .padding(.medium)

            if let helperText, !helperText.isEmpty {
                Text(helperText)
                    .subheadline()
                    .foregroundStyle(Color.onSurfaceSecondary)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .paddingContent()
        .safeAreaBarBottom {
            action
                .buttonStyle(.primary)
                .accent()
                .paddingContent()
                .disabled(text.isEmpty)
        }
        .navigationTitle(label)
        .toolbarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(Strings.close, systemImage: "xmark", role: .cancel) {
                    dismiss()
                }
                .labelStyle(.toolbar)
                .buttonStyle(.toolbarSecondary)
                #if !os(tvOS) && !os(watchOS)
                .keyboardShortcut(.cancelAction)
                #endif
            }
        }
        .onAppear {
            isFocused = true
        }
    }
}

#Preview {
    @Previewable @State var text = "Alexander"

    NavigationStack {
        FieldEditor("Your name", placeholder: "Name", text: $text) {
            Button("Save") {}
        }
    }
}
