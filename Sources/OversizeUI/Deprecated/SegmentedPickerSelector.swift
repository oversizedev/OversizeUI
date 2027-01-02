//
// Copyright © 2021 Alexander Romanov
// SegmentedPickerSelector.swift, created on 12.08.2021
//

import SwiftUI

@available(*, deprecated, message: "Use SegmentedControl")
public struct SegmentedPickerSelector<Element: Equatable, Content: View, Selection: View>: View {
    @Binding private var selection: Element

    private let data: [Element]
    private let selectionView: () -> Selection?
    private let content: (Element, Bool) -> Content
    private let action: (() -> Void)?

    public init(
        _ data: [Element],
        selection: Binding<Element>,
        @ViewBuilder content: @escaping (Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping () -> Selection? = { nil },
        action: (() -> Void)? = nil
    ) {
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.action = action
        _selection = selection
    }

    public var body: some View {
        SegmentedControl(selection: selectedIndex) {
            ForEach(Array(data.enumerated()), id: \.offset) { index, element in
                content(element, element == selection)
                    .background {
                        if element == selection {
                            selectionView()
                        }
                    }
                    .tag(index as Int?)
            }
        }
    }

    private var selectedIndex: Binding<Int?> {
        Binding(
            get: { data.lastIndex(of: selection) },
            set: { index in
                guard let index, data.indices.contains(index) else { return }
                selection = data[index]
                action?()
            }
        )
    }
}

@available(*, deprecated, message: "Use SegmentedControl")
public extension SegmentedPickerSelector where Selection == EmptyView {
    init(
        _ data: [Element],
        selection: Binding<Element>,
        @ViewBuilder content: @escaping (Element, Bool) -> Content,
        action: (() -> Void)? = nil
    ) {
        self.init(data, selection: selection, content: content, selectionView: { EmptyView() }, action: action)
    }
}

// MARK: - Styles

@available(*, deprecated, message: "Use SegmentedControlStyle, SegmentedControlSelectionStyle and SegmentedControlLayout")
public enum SegmentedControlStyleType: Sendable {
    case `default`
    case island(selected: SegmentedControlSeletionStyle = .shadowSurface)
    case islandLeading(selected: SegmentedControlSeletionStyle = .shadowSurface)
    case islandScroll(selected: SegmentedControlSeletionStyle = .shadowSurface)
    case onlySelection(selected: SegmentedControlSeletionStyle = .shadowSurface)
    case onlySelectionLeading(selected: SegmentedControlSeletionStyle = .shadowSurface)
    case onlySelectionScroll(selected: SegmentedControlSeletionStyle = .shadowSurface)

    var style: SegmentedControlStyle {
        switch self {
        case .default:
            .filled
        case .island, .islandLeading, .islandScroll:
            .island
        case .onlySelection, .onlySelectionLeading, .onlySelectionScroll:
            .plain
        }
    }

    var layout: SegmentedControlLayout {
        switch self {
        case .default, .island, .onlySelection:
            .fill
        case .islandLeading, .onlySelectionLeading:
            .leading
        case .islandScroll, .onlySelectionScroll:
            .scroll
        }
    }

    var selection: SegmentedControlSelectionStyle {
        switch self {
        case .default:
            .raised
        case let .island(selected), let .islandLeading(selected), let .islandScroll(selected),
             let .onlySelection(selected), let .onlySelectionLeading(selected), let .onlySelectionScroll(selected):
            selected.selection
        }
    }
}

@available(*, deprecated, renamed: "SegmentedControlSelectionStyle")
public enum SegmentedControlSeletionStyle: Sendable {
    case shadowSurface
    case graySurface
    case accentSurface

    var selection: SegmentedControlSelectionStyle {
        switch self {
        case .shadowSurface:
            .raised
        case .graySurface:
            .gray
        case .accentSurface:
            .accent
        }
    }
}

@available(*, deprecated, message: "Use segmentedControlStyle, segmentedControlSelection and segmentedControlLayout")
public extension View {
    func segmentedControlStyle(_ type: SegmentedControlStyleType) -> some View {
        segmentedControlStyle(type.style)
            .segmentedControlSelection(type.selection)
            .segmentedControlLayout(type.layout)
    }
}
