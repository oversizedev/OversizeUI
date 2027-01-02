//
// Copyright © 2021 Alexander Romanov
// GridSelect.swift, created on 11.09.2021
//

import SwiftUI

public struct GridSelect<Element: Equatable, Content: View, Selection: View>: View {
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.gridSelectStyle) private var style

    public typealias Data = [Element]

    @State private var tappedIndex: Data.Index?
    @Binding private var selection: Data.Element

    private let radius: Space
    private let data: Data
    private let spacing: Space
    private let selectionView: () -> Selection?
    private let content: (Data.Element, Bool) -> Content
    private let action: (() -> Void)?

    public init(
        _ data: Data,
        selection: Binding<Data.Element>,
        radius: Space = .xSmall,
        spacing: Space = .xSmall,
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping () -> Selection? = { nil },
        action: (() -> Void)? = nil
    ) {
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.radius = radius
        self.spacing = spacing
        self.action = action
        _selection = selection
    }

    public var body: some View {
        style
            .makeBody(
                configuration: GridSelectConfiguration(
                    label: GridSelectConfiguration.Label(content: gridSelect)
                )
            )
    }

    private var selectedIndex: Data.Index? {
        if let tappedIndex, data.indices.contains(tappedIndex), data[tappedIndex] == selection {
            return tappedIndex
        }
        return data.lastIndex(of: selection)
    }

    private var gridSelect: some View {
        let selectedIndex = selectedIndex

        return LazyVGrid(
            columns: [GridItem(spacing: spacing.rawValue), GridItem(spacing: spacing.rawValue)],
            spacing: spacing.rawValue
        ) {
            ForEach(data.indices, id: \.self) { index in
                let isSelected = selectedIndex == index

                Button {
                    tappedIndex = index
                    selection = data[index]
                    action?()
                } label: {
                    content(data[index], isSelected)
                        .padding(selectionIconEdges, selectionIconSpace)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background {
                            if isSelected {
                                selectionSurface
                            }
                        }
                        .overlay {
                            if isSelected {
                                selectionOverlay
                            }
                        }
                        .background(getUnselection(unselectionStyle: style.unselectionStyle))
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .animation(.easeInOut(duration: 0.3), value: selection)
    }

    private var selectionIconEdges: SwiftUI.Edge.Set {
        switch style.icon {
        case .none:
            []
        case let .checkbox(alignment), let .radio(alignment):
            switch alignment.vertical {
            case .top:
                .top
            case .bottom:
                .bottom
            default:
                .horizontal
            }
        }
    }

    private var selectionIconSpace: CGFloat {
        Space.large.rawValue + Space.small.rawValue
    }

    private var selectionOverlay: some View {
        ZStack {
            selectionBorder
            getSelectionIcon(icon: style.icon)
            selectionView()
        }
    }

    @ViewBuilder
    private var selectionSurface: some View {
        if style.selectionStyle == .shadowSurface {
            RoundedRectangle(cornerRadius: radius.rawValue, style: .continuous)
                .fill(Color.surfacePrimary)
                .overlay {
                    RoundedRectangle(cornerRadius: radius.rawValue, style: .continuous)
                        .stroke(
                            theme.borderControls ? Color.border : Color.surfaceSecondary,
                            lineWidth: CGFloat(theme.borderSize)
                        )
                }
                .shadowElevation(.z2)
        }
    }

    @ViewBuilder
    private var selectionBorder: some View {
        switch style.selectionStyle {
        case .shadowSurface:
            EmptyView()
        case .graySurface:
            RoundedRectangle(cornerRadius: radius.rawValue, style: .continuous)
                .strokeBorder(Color.onSurfaceSecondary, lineWidth: 2)
        case .accentSurface:
            RoundedRectangle(cornerRadius: radius.rawValue, style: .continuous)
                .strokeBorder(Color.blue, lineWidth: 2)
        }
    }

    @ViewBuilder
    private func getUnselection(unselectionStyle: GridSelectUnselectionStyle) -> some View {
        switch unselectionStyle {
        case .clean:
            EmptyView()
        case .surface:
            RoundedRectangle(
                cornerRadius: radius.rawValue,
                style: .continuous
            )
            .fill(Color.surfaceSecondary)
            .overlay(
                RoundedRectangle(
                    cornerRadius: radius.rawValue,
                    style: .continuous
                )
                .stroke(
                    theme.borderControls
                        ? Color.border
                        : Color.surfaceSecondary,
                    lineWidth: CGFloat(theme.borderSize)
                )
            )
        }
    }

    @ViewBuilder
    private func getSelectionIcon(icon: GridSelectSelectionIconStyle) -> some View {
        switch icon {
        case .none:
            EmptyView()
        case let .checkbox(alignment):
            ZStack(alignment: alignment) {
                Color.clear

                ZStack {
                    Circle()
                        .foregroundColor(Color.surfacePrimary)
                        .shadowElevation(.z2)
                    Image.Base.Check.mini.icon(.onSurfacePrimary)
                }.frame(width: .large, height: .large)
                    .padding(.small)
            }
        case let .radio(alignment):
            ZStack(alignment: alignment) {
                Color.clear

                ZStack {
                    Circle()
                        .foregroundColor(Color.accent)
                        .shadowElevation(.z2)
                    Circle()
                        .foregroundColor(Color.onPrimary)
                        .frame(width: .small, height: .small)
                }.frame(width: .large, height: .large)
                    .padding(.small)
            }
        }
    }
}

public extension GridSelect where Selection == EmptyView {
    init(
        _ data: Data,
        selection: Binding<Data.Element>,
        radius: Space = .xSmall,
        spacing: Space = .xSmall,
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        action: (() -> Void)? = nil
    ) {
        self.data = data
        self.content = content
        self.radius = radius
        self.spacing = spacing
        selectionView = { nil }
        self.action = action

        _selection = selection
    }
}

// swiftlint:disable all
private struct GridSelectPreview: View {
    var items = ["One", "Two", "Three", "Four"]

    @State var selection = ""

    var body: some View {
        GridSelect(
            items,
            selection: $selection,
            content: { item, _ in
                VStack {
                    Image.Base.category.icon()
                    Text(item)
                }
                .padding()
            }
        )
        .padding()
    }
}

#Preview("Default") {
    GridSelectPreview()
}

#Preview("Selection Only") {
    GridSelectPreview()
        .gridSelectStyle(SelectionOnlyGridSelectStyle())
}
