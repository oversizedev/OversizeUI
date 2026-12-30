//
// Copyright © 2026 Alexander Romanov
// FieldBackground.swift, created on 31.12.2026
//

import SwiftUI

extension EnvironmentValues {
    @Entry var isFieldInvalid: Bool = false
}

struct FieldBackground: View {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.fieldPosition) private var fieldPosition: VerticalAlignment?
    @Environment(\.isFieldInvalid) private var isInvalid: Bool

    private let fill: Color
    private let idleBorder: Color
    private let radius: CGFloat
    private let isFocused: Bool

    nonisolated init(
        fill: Color,
        idleBorder: Color = .clear,
        radius: CGFloat = .xSmall,
        isFocused: Bool = false
    ) {
        self.fill = fill
        self.idleBorder = idleBorder
        self.radius = radius
        self.isFocused = isFocused
    }

    var body: some View {
        shape
            .fill(fill)
            .overlay {
                shape.stroke(borderColor, lineWidth: isFocused || isInvalid ? 2 : theme.borderSize)
            }
    }

    private var shape: UnevenRoundedRectangle {
        let topRadius = fieldPosition == .bottom || fieldPosition == .center ? CGFloat.zero : radius
        let bottomRadius = fieldPosition == .top || fieldPosition == .center ? CGFloat.zero : radius

        return UnevenRoundedRectangle(
            topLeadingRadius: topRadius,
            bottomLeadingRadius: bottomRadius,
            bottomTrailingRadius: bottomRadius,
            topTrailingRadius: topRadius,
            style: .continuous
        )
    }

    private var borderColor: Color {
        if isInvalid {
            Color.error
        } else if isFocused {
            Color.accentColor
        } else if theme.borderTextFields {
            Color.border
        } else {
            idleBorder
        }
    }
}

#Preview {
    VStack {
        FieldBackground(fill: .surfaceSecondary)
        FieldBackground(fill: .surfacePrimary, isFocused: true)
        FieldBackground(fill: .surfaceSecondary)
            .environment(\.isFieldInvalid, true)
        FieldBackground(fill: .surfaceSecondary)
            .fieldPosition(.top)
    }
    .frame(height: 240)
    .padding()
}
