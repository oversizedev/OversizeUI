//
// Copyright © 2026 Alexander Romanov
// SegmentedControlSegment.swift, created on 31.12.2026
//

import SwiftUI

struct SegmentedControlSegment<Label: View>: View {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.controlRadius) private var controlRadius: CGFloat
    @Environment(\.segmentedPickerMargins) private var margins: SwiftUI.EdgeInsets
    @Environment(\.segmentedControlStyle) private var style: SegmentedControlStyle
    @Environment(\.segmentedControlSelection) private var selectionStyle: SegmentedControlSelectionStyle
    @Environment(\.segmentedControlLayout) private var layout: SegmentedControlLayout

    private let isSelected: Bool
    private let action: () -> Void
    private let label: Label

    init(
        isSelected: Bool,
        action: @escaping () -> Void,
        @ViewBuilder label: () -> Label
    ) {
        self.isSelected = isSelected
        self.action = action
        self.label = label()
    }

    var body: some View {
        Button(action: action) {
            label
                .body(.semibold)
                .foregroundStyle(isSelected && selectionStyle == .accent ? Color.onPrimary : Color.onSurfacePrimary)
                .multilineTextAlignment(.center)
                .frame(maxWidth: layout == .fill ? .infinity : nil)
                .padding(segmentMargins)
                .background {
                    if style == .island, !isSelected {
                        island
                    }
                }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var segmentMargins: SwiftUI.EdgeInsets {
        .init(
            top: margins.top - .xxSmall,
            leading: margins.leading,
            bottom: margins.bottom - .xxSmall,
            trailing: margins.trailing
        )
    }

    private var island: some View {
        RoundedRectangle(cornerRadius: controlRadius, style: .continuous)
            .fill(Color.surfaceSecondary)
            .overlay {
                RoundedRectangle(cornerRadius: controlRadius, style: .continuous)
                    .stroke(
                        theme.borderControls ? Color.border : Color.surfaceSecondary,
                        lineWidth: theme.borderSize
                    )
            }
    }
}

#Preview {
    HStack {
        SegmentedControlSegment(isSelected: true) {} label: {
            Text("Selected")
        }

        SegmentedControlSegment(isSelected: false) {} label: {
            Text("Other")
        }
    }
    .segmentedControlStyle(.island)
    .padding()
}
