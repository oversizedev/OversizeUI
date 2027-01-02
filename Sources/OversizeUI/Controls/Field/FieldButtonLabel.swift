//
// Copyright © 2026 Alexander Romanov
// FieldButtonLabel.swift, created on 31.12.2026
//

import SwiftUI

struct FieldButtonLabel<Value: View, Accessory: View>: View {
    @Environment(\.fieldLabelPosition) private var labelPosition: FieldLabelPosition

    private let label: String
    private let hasValue: Bool
    private let value: Value
    private let accessory: Accessory

    init(
        _ label: String,
        hasValue: Bool,
        @ViewBuilder value: () -> Value,
        @ViewBuilder accessory: () -> Accessory
    ) {
        self.label = label
        self.hasValue = hasValue
        self.value = value()
        self.accessory = accessory()
    }

    var body: some View {
        HStack(spacing: .zero) {
            if labelPosition == .overInput {
                overInputContent
            } else if hasValue {
                value
                    .accessibilityLabel { content in
                        Text(label)
                        content
                    }
            } else {
                placeholder
            }

            Spacer()

            accessory
        }
    }

    private var overInputContent: some View {
        ZStack(alignment: .leading) {
            VStack(alignment: .leading, spacing: .zero) {
                Text(label)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .onSurfaceTertiary()

                if hasValue {
                    value
                } else {
                    placeholder
                }
            }
            .opacity(hasValue ? 1 : 0)
            .accessibilityHidden(!hasValue)

            if !hasValue {
                placeholder
            }
        }
        .padding(.vertical, -6)
    }

    private var placeholder: some View {
        Text(label)
            .onSurfaceTertiary()
    }
}

#Preview {
    VStack {
        FieldButtonLabel("City", hasValue: true) {
            Text("Paris")
        } accessory: {
            Image.Base.chevronDown.icon()
        }

        FieldButtonLabel("City", hasValue: false) {
            EmptyView()
        } accessory: {
            Image.Base.chevronDown.icon()
        }
    }
    .fieldLabelPosition(.overInput)
    .padding()
}
