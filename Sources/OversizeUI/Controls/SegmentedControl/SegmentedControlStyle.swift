//
// Copyright © 2021 Alexander Romanov
// SegmentedControlStyle.swift, created on 11.09.2021
//

import SwiftUI

public enum SegmentedControlStyle: Sendable, CaseIterable {
    case filled
    case plain
    case island
}

public enum SegmentedControlSelectionStyle: Sendable, CaseIterable {
    case raised
    case gray
    case accent
}

public enum SegmentedControlLayout: Sendable, CaseIterable {
    case fill
    case leading
    case scroll
}

public extension EnvironmentValues {
    @Entry var segmentedControlStyle: SegmentedControlStyle = .filled
    @Entry var segmentedControlSelection: SegmentedControlSelectionStyle = .raised
    @Entry var segmentedControlLayout: SegmentedControlLayout = .fill
}

public extension View {
    func segmentedControlStyle(_ style: SegmentedControlStyle) -> some View {
        environment(\.segmentedControlStyle, style)
    }

    func segmentedControlSelection(_ style: SegmentedControlSelectionStyle) -> some View {
        environment(\.segmentedControlSelection, style)
    }

    func segmentedControlLayout(_ layout: SegmentedControlLayout) -> some View {
        environment(\.segmentedControlLayout, layout)
    }
}
