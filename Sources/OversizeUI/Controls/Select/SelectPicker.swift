//
// Copyright © 2024 Alexander Romanov
// SelectPicker.swift, created on 29.02.2024
//

import SwiftUI

// swiftlint:disable all
public struct SelectPicker<Element: Hashable, Content: View, Actions: View, ContentUnavailable: View>: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.theme) private var theme: ThemeSettings
    @Environment(\.selectStyle) private var selectStyle
    @Environment(\.selectPickerCloseButton) private var closeButtonVisibility
    public typealias Data = [Element]

    @Binding private var selection: Data.Element
    private let data: Data
    private let title: String?
    private let content: (Data.Element, Bool) -> Content
    private let contentUnavailable: ContentUnavailable?
    @State private var selectedIndex: Data.Index? = nil
    let actions: Group<Actions>?

    public init(
        _ title: String? = nil,
        _ data: Data,
        selection: Binding<Data.Element>,
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder actions: @escaping () -> Actions,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.title = title
        self.data = data
        self.content = content
        self.contentUnavailable = contentUnavailable()
        self.actions = Group { actions() }
        _selection = selection
    }

    public var body: some View {
        Layout(title ?? "") {
            if data.isEmpty, let contentUnavailable {
                Section {
                    contentUnavailable
                }
                .sectionBackgroundStyle(.plain)
            } else {
                Section {
                    sectionContent
                }
            }
        }
        .listLayoutStyle(layoutStyle)
        .toolbar {
            if closeButtonVisibility != .hidden {
                ToolbarItem(placement: .cancellationAction) {
                    Button(
                        Strings.close,
                        systemImage: "xmark",
                        role: .cancel,
                        action: {
                            dismiss()
                        }
                    )
                    .labelStyle(.toolbar)
                    .buttonStyle(.toolbarSecondary)
                    #if !os(tvOS) && !os(watchOS)
                    .keyboardShortcut(.cancelAction)
                    #endif
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                actions
            }
        }
        .toolbarTitleDisplayMode(.inline)
        .onAppear {
            defaultSelect()
        }
    }

    private var layoutStyle: ListLayoutStyle {
        switch selectStyle {
        case .default:
            .plain
        case .section:
            .insetGrouped
        case .wheel:
            #if os(iOS)
            .insetGrouped
            #else
            .plain
            #endif
        }
    }

    @ViewBuilder
    private var sectionContent: some View {
        switch selectStyle {
        case .default, .section:
            rows
        case .wheel:
            #if os(iOS)
            wheel
            #else
            rows
            #endif
        }
    }

    #if os(iOS)
    private var wheel: some View {
        Picker("", selection: $selection) {
            ForEach(data, id: \.self) { item in
                content(item, selection == item)
            }
        }
        .labelsHidden()
        .pickerStyle(.wheel)
    }
    #endif

    private var rows: some View {
        ForEach(data.indices, id: \.self) { index in
            Radio(isOn: index == selectedIndex) {
                selectedIndex = index
                selection = data[index]
                dismiss()
            } label: {
                content(
                    data[index],
                    selectedIndex == index
                )
                .headline()
                .onSurfacePrimary()
            }
        }
    }

    private func defaultSelect() {
        var index = 0
        for dataValue in data {
            if selection == dataValue {
                selectedIndex = index
            }
            index += 1
        }
    }
}

public extension SelectPicker where ContentUnavailable == Never {
    init(
        _ title: String? = nil,
        _ data: Data,
        selection: Binding<Data.Element>,
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder actions: @escaping () -> Actions
    ) {
        self.title = title
        self.data = data
        self.content = content
        self.actions = Group { actions() }
        contentUnavailable = nil
        _selection = selection
    }
}

public extension SelectPicker where Actions == Never {
    init(
        _ title: String? = nil,
        _ data: Data,
        selection: Binding<Data.Element>,
        activeModal _: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.title = title
        self.data = data
        self.content = content
        actions = nil
        self.contentUnavailable = contentUnavailable()
        _selection = selection
    }
}

public extension SelectPicker where ContentUnavailable == Never, Actions == Never {
    init(
        _ title: String? = nil,
        _ data: Data,
        selection: Binding<Data.Element>,
        activeModal _: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content
    ) {
        self.title = title
        self.data = data
        self.content = content
        actions = nil
        contentUnavailable = nil
        _selection = selection
    }
}
