//
// Copyright © 2026 Alexander Romanov
// SegmentedControlSelectionShape.swift, created on 31.12.2026
//

import SwiftUI

struct SegmentedControlSelectionShape: View {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.platform) private var platform: Platform
    @Environment(\.controlRadius) private var controlRadius: CGFloat
    @Environment(\.segmentedControlStyle) private var style: SegmentedControlStyle
    @Environment(\.segmentedControlSelection) private var selectionStyle: SegmentedControlSelectionStyle

    var body: some View {
        switch selectionStyle {
        case .raised:
            shape
                .fill(Color.surfacePrimary)
                .overlay(border)
                .shadowElevation(platform == .macOS ? .z0 : .z2)
        case .gray:
            if style == .island {
                shape.strokeBorder(Color.onSurfaceSecondary, lineWidth: 2)
            } else {
                shape
                    .fill(style == .filled ? Color.surfaceTertiary : Color.surfaceSecondary)
                    .overlay(border)
            }
        case .accent:
            shape.fill(Color.accent)
        }
    }

    private var shape: RoundedRectangle {
        RoundedRectangle(
            cornerRadius: style == .filled ? max(controlRadius - .xxxSmall, .zero) : controlRadius,
            style: .continuous
        )
    }

    private var border: some View {
        shape.stroke(
            theme.borderControls ? Color.border : Color.surfaceSecondary,
            lineWidth: theme.borderSize
        )
    }
}

#Preview {
    SegmentedControlSelectionShape()
        .frame(width: 120, height: 40)
        .padding()
}
