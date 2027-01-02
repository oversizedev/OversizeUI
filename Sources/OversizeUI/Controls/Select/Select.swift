//
// Copyright © 2021 Alexander Romanov
// Select.swift, created on 16.06.2020
//

import SwiftUI

// swiftlint:disable all
public struct Select<Element: Equatable, Content: View, Selection: View, Actions: View, ContentUnavailable: View>: View {
    @Environment(\.fieldLabelPosition) private var labelPosition: FieldLabelPosition
    public typealias Data = [Element]

    @Binding private var selection: Data.Element
    @Binding private var showModalBinding: Bool?
    private let data: Data
    private let label: String
    private let message: FieldMessage?
    private let content: (Data.Element, Bool) -> Content
    private let contentUnavailable: ContentUnavailable?
    @State private var selectedIndex: Data.Index? = 0
    private let selectionView: (Data.Element) -> Selection
    @State private var showModal = false
    @State private var isSelected = false
    let actions: Group<Actions>?

    public init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data.Element>,
        message: FieldMessage? = nil,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data.Element) -> Selection,
        @ViewBuilder actions: @escaping () -> Actions,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.label = label
        self.message = message
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.contentUnavailable = contentUnavailable()
        self.actions = Group { actions() }
        _showModalBinding = activeModal
        _selection = selection
    }

    public var body: some View {
        FieldContainer(labelPosition == .adjacent ? label : nil, message: message) {
            Button {
                if showModalBinding != nil {
                    showModalBinding?.toggle()
                } else {
                    showModal.toggle()
                }
            } label: {
                FieldButtonLabel(label, hasValue: selectedElement != nil) {
                    if let selectedElement {
                        selectionView(selectedElement)
                    }
                } accessory: {
                    Image.Base.chevronDown.icon(.onSurfacePrimary)
                }
            }
            .buttonStyle(.field)
        }
        .sheet(isPresented: $showModal) {
            NavigationStack {
                #if os(iOS)
                modal
                    .presentationDetents(data.count < 4 ? [.medium, .large] : [.large])
                    .presentationDragIndicator(.hidden)
                #else
                modal
                #endif
            }
        }
        .onChange(of: showModalBinding) { _, newValue in
            if let newValue, newValue != showModal {
                showModal = newValue
            }
        }
        .onChange(of: showModal) { _, newValue in
            if showModalBinding != nil, showModalBinding != newValue {
                showModalBinding = newValue
            }
        }
        .onAppear {
            if let showModalBinding, showModalBinding != showModal {
                showModal = showModalBinding
            }
            updateSelectionState()
        }
        .onChange(of: data) {
            updateSelectionState()
        }
        .onChange(of: selection) {
            updateSelectionState()
        }
    }

    private var selectedElement: Data.Element? {
        guard isSelected, let selectedIndex, data.indices.contains(selectedIndex) else { return nil }
        return data[selectedIndex]
    }

    private func updateSelectionState() {
        for (index, dataValue) in data.enumerated() {
            if selection == dataValue {
                selectedIndex = index
                isSelected = true
                return
            }
        }
        selectedIndex = nil
        isSelected = false
    }

    private var modal: some View {
        Layout(label) {
            if data.isEmpty, let contentUnavailable {
                Section {
                    contentUnavailable
                }
                .sectionBackgroundStyle(.plain)
            } else {
                Section {
                    ForEach(data.indices, id: \.self) { index in
                        Radio(isOn: index == selectedIndex) {
                            selectedIndex = index
                            selection = data[index]
                            isSelected = true
                            showModal.toggle()
                        } label: {
                            content(
                                data[index],
                                selectedIndex == index
                            )
                            .headline()
                            .onSurfacePrimary()
                            .selectOptionMargins()
                        }
                    }
                }
            }
        }
        .listLayoutStyle(.insetGrouped)
        .toolbarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(
                    Strings.close,
                    systemImage: "xmark",
                    role: .cancel,
                    action: {
                        showModal = false
                    }
                )
                .labelStyle(.toolbar)
                .buttonStyle(.toolbarSecondary)
                #if !os(tvOS) && !os(watchOS)
                .keyboardShortcut(.cancelAction)
                #endif
            }

            ToolbarItem(placement: .confirmationAction) {
                actions
            }
        }
    }
}

public extension Select where ContentUnavailable == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data.Element>,
        message: FieldMessage? = nil,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data.Element) -> Selection,
        @ViewBuilder actions: @escaping () -> Actions
    ) {
        self.label = label
        self.message = message
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.actions = Group { actions() }
        contentUnavailable = nil
        _showModalBinding = activeModal
        _selection = selection
    }
}

public extension Select where Actions == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data.Element>,
        message: FieldMessage? = nil,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data.Element) -> Selection,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.label = label
        self.message = message
        self.data = data
        self.content = content
        self.selectionView = selectionView
        actions = nil
        self.contentUnavailable = contentUnavailable()
        _showModalBinding = activeModal
        _selection = selection
    }
}

public extension Select where ContentUnavailable == Never, Actions == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data.Element>,
        message: FieldMessage? = nil,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data.Element) -> Selection
    ) {
        self.label = label
        self.message = message
        self.data = data
        self.content = content
        self.selectionView = selectionView
        actions = nil
        contentUnavailable = nil
        _showModalBinding = activeModal
        _selection = selection
    }
}

// swiftlint:disable all
struct SelectPreview: View {
    var items = ["One", "Two", "Three", "Four"]

    @State var selection = ""

    var body: some View {
        VStack {
            Select("Select", items, selection: $selection) { item, _ in
                Text(item)
            } selectionView: { selected in
                Text(selected)
            }
        }
        .padding()
    }
}

#Preview {
    SelectPreview()
}
