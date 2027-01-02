//
// Copyright © 2021 Alexander Romanov
// SegmentedControl.swift, created on 12.08.2021
//

import SwiftUI

public struct SegmentedControl<SelectionValue: Hashable, Content: View>: View {
    @Environment(\.controlRadius) private var controlRadius: CGFloat
    @Environment(\.segmentedControlStyle) private var style: SegmentedControlStyle
    @Environment(\.segmentedControlLayout) private var layout: SegmentedControlLayout
    @Namespace private var namespace

    @Binding private var selection: SelectionValue
    private let label: String?
    private let message: FieldMessage?
    private let content: Content

    public init(
        _ label: String? = nil,
        selection: Binding<SelectionValue>,
        message: FieldMessage? = nil,
        @ViewBuilder content: () -> Content
    ) {
        self.label = label
        _selection = selection
        self.message = message
        self.content = content()
    }

    public var body: some View {
        if label == nil, message == nil {
            control
        } else {
            FieldContainer(label, message: message) {
                control
            }
        }
    }

    @ViewBuilder
    private var control: some View {
        switch layout {
        case .fill, .leading:
            styledSegments
        case .scroll:
            ScrollViewReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    styledSegments
                }
                .onAppear {
                    proxy.scrollTo(selection)
                }
                .onChange(of: selection) { _, newValue in
                    withAnimation(.easeInOut(duration: 0.3)) {
                        proxy.scrollTo(newValue)
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var styledSegments: some View {
        switch style {
        case .filled:
            segments
                .padding(.xxxSmall)
                .background(Color.surfaceSecondary)
                .cornerRadius(controlRadius)
        case .plain, .island:
            segments
        }
    }

    private var segments: some View {
        Group(subviews: content) { subviews in
            HStack(spacing: .zero) {
                ForEach(subviews) { subview in
                    segment(subview)
                }
            }
            .background {
                if subviews.contains(where: { value(of: $0) == selection }) {
                    SegmentedControlSelectionShape()
                        .matchedGeometryEffect(id: selection, in: namespace, isSource: false)
                }
            }
            .animation(.easeInOut(duration: 0.3), value: selection)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel(label ?? "")
    }

    @ViewBuilder
    private func segment(_ subview: Subview) -> some View {
        if let segmentValue = value(of: subview) {
            SegmentedControlSegment(isSelected: segmentValue == selection) {
                selection = segmentValue
            } label: {
                subview
            }
            .matchedGeometryEffect(id: segmentValue, in: namespace)
            .id(segmentValue)
            .padding(.trailing, style == .island ? .xSmall : .zero)
        } else {
            subview
        }
    }

    private func value(of subview: Subview) -> SelectionValue? {
        subview.containerValues.tag(for: SelectionValue.self)
    }
}

// MARK: - Data

public extension SegmentedControl {
    init<Data: RandomAccessCollection, SegmentLabel: View>(
        _ data: Data,
        selection: Binding<SelectionValue>,
        message: FieldMessage? = nil,
        @ViewBuilder segment: @escaping (SelectionValue) -> SegmentLabel
    ) where Data.Element == SelectionValue, Content == SegmentedControlItems<Data, SegmentLabel> {
        self.init(nil, selection: selection, message: message) {
            SegmentedControlItems(data: data, label: segment)
        }
    }

    init<Data: RandomAccessCollection, SegmentLabel: View>(
        _ label: String,
        _ data: Data,
        selection: Binding<SelectionValue>,
        message: FieldMessage? = nil,
        @ViewBuilder segment: @escaping (SelectionValue) -> SegmentLabel
    ) where Data.Element == SelectionValue, Content == SegmentedControlItems<Data, SegmentLabel> {
        self.init(label, selection: selection, message: message) {
            SegmentedControlItems(data: data, label: segment)
        }
    }
}

public struct SegmentedControlItems<Data: RandomAccessCollection, Label: View>: View where Data.Element: Hashable {
    let data: Data
    let label: (Data.Element) -> Label

    public var body: some View {
        ForEach(Array(data), id: \.self) { element in
            label(element)
                .tag(element)
        }
    }
}

// MARK: - Previews

#Preview("Styles") {
    @Previewable @State var selection = "Day"
    let periods = ["Day", "Week", "Month"]

    ScrollView {
        VStack(alignment: .leading, spacing: .small) {
            ForEach(SegmentedControlStyle.allCases, id: \.self) { style in
                ForEach(SegmentedControlSelectionStyle.allCases, id: \.self) { selectionStyle in
                    SegmentedControl(periods, selection: $selection) { period in
                        Text(period)
                    }
                    .segmentedControlStyle(style)
                    .segmentedControlSelection(selectionStyle)
                }
            }
        }
        .padding()
    }
}

#Preview("Label and message") {
    @Previewable @State var selection: Int? = nil

    SegmentedControl("Priority", selection: $selection, message: .error("Choose a priority")) {
        Text("Low").tag(0)
        Text("High").tag(1)
    }
    .padding()
}

#Preview("Layout") {
    @Previewable @State var selection = 0

    VStack(alignment: .leading, spacing: .small) {
        ForEach(SegmentedControlLayout.allCases, id: \.self) { layout in
            SegmentedControl(selection: $selection) {
                Text("One").tag(0)
                Text("Two").tag(1)
            }
            .segmentedControlLayout(layout)
        }
    }
    .padding()
}
