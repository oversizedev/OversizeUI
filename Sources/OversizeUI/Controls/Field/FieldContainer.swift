//
// Copyright © 2026 Alexander Romanov
// FieldContainer.swift, created on 31.12.2026
//

import SwiftUI

public struct FieldContainer<Content: View>: View {
    @Environment(\.platform) private var platform: Platform

    private let label: String?
    private let message: FieldMessage?
    private let content: Content

    public init(
        _ label: String? = nil,
        message: FieldMessage? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.label = label
        self.message = message
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: platform == .macOS ? .xxxSmall : .xSmall) {
            if let label, !label.isEmpty {
                Text(label)
                    .subheadline(.medium)
                    .foregroundStyle(platform == .macOS ? Color.onSurfaceSecondary : Color.onSurfacePrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .offset(x: captionOffset)
                    .accessibilityHidden(true)
            }

            content
                .environment(\.isFieldInvalid, message?.isError == true)

            if let message, !message.text.isEmpty {
                FieldMessageView(message)
                    .offset(x: captionOffset)
                    .transition(.opacity)
            }
        }
        .animation(.easeIn(duration: 0.15), value: message)
        .onChange(of: message) { _, newValue in
            if let newValue, newValue.isError {
                AccessibilityNotification.Announcement(newValue.text).post()
            }
        }
    }

    private var captionOffset: CGFloat {
        platform == .macOS ? 4 : 0
    }
}

#Preview {
    FieldContainer("Label", message: .error("Something is wrong")) {
        Text("Content")
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.surfaceSecondary)
    }
    .padding()
}
