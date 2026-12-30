//
// Copyright © 2026 Alexander Romanov
// FieldMessage.swift, created on 31.12.2026
//

import SwiftUI

public enum FieldMessage: Equatable, Sendable {
    case helper(String)
    case error(String)
    case success(String)

    public var text: String {
        switch self {
        case let .helper(text), let .error(text), let .success(text):
            text
        }
    }

    public var isError: Bool {
        if case .error = self {
            return true
        }
        return false
    }

    var color: Color {
        switch self {
        case .helper:
            Color.onSurfaceSecondary
        case .error:
            Color.error
        case .success:
            Color.success
        }
    }

    var image: Image? {
        switch self {
        case .helper:
            nil
        case .error:
            Image.Base.Exclamationmark.circle
        case .success:
            Image.Base.check
        }
    }
}

struct FieldMessageView: View {
    private let message: FieldMessage

    init(_ message: FieldMessage) {
        self.message = message
    }

    var body: some View {
        HStack(alignment: .center, spacing: .xxxSmall) {
            if let image = message.image {
                Icon(image)
                    .iconColor(message.color)
                    .iconSize(.small)
                    .accessibilityHidden(true)
            }

            Text(message.text)
                .subheadline(.medium)
                .foregroundStyle(message.color)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: .small) {
        FieldMessageView(.helper("We will not share it"))
        FieldMessageView(.error("Invalid email"))
        FieldMessageView(.success("Email confirmed"))
    }
    .padding()
}
