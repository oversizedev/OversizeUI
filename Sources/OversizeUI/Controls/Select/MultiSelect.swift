//
// Copyright © 2021 Alexander Romanov
// MultiSelect.swift, created on 10.02.2023
//

import SwiftUI

// swiftlint:disable all
public struct MultiSelect<Element: Equatable, Content: View, Selection: View, Actions: View, ContentUnavailable: View>: View {
    @Environment(\.theme) private var theme: ThemeSettings
    public typealias Data = [Element]

    @Binding private var selection: Data
    private let data: Data
    private let label: String
    private let content: (Data.Element, Bool) -> Content
    private let contentUnavailable: ContentUnavailable?
    private let selectionView: (Data) -> Selection
    @State private var showModal = false
    @Binding private var showModalBinding: Bool?
    @State var selectedIndexes: [Int] = []
    let actions: Group<Actions>?

    public init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data>,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data) -> Selection,
        @ViewBuilder actions: @escaping () -> Actions,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.label = label
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.actions = Group { actions() }
        self.contentUnavailable = contentUnavailable()
        _showModalBinding = activeModal
        _selection = selection
    }

    public var body: some View {
        ZStack {
            Button {
                if showModalBinding != nil {
                    showModalBinding?.toggle()
                } else {
                    showModal.toggle()
                }
            } label: {
                if selectedIndexes.isEmpty {
                    Text(label)
                } else {
                    selectionView(selection)
                }
                Spacer()
                Image.Base.chevronDown.icon(.onSurfacePrimary)
            }
            .frame(minWidth: 0, maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(
                    cornerRadius: .xSmall,
                    style: .continuous
                )
                .fill(Color.surfaceSecondary)
                .overlay(
                    RoundedRectangle(
                        cornerRadius: .xSmall,
                        style: .continuous
                    )
                    .stroke(
                        theme.borderTextFields
                            ? Color.border
                            : Color.surfaceSecondary,
                        lineWidth: CGFloat(theme.borderSize)
                    )
                )
            )
            .headline()
            .foregroundColor(.onSurfacePrimary)
            .sheet(isPresented: $showModal) {
                #if os(iOS)
                modal
                    .presentationDetents(data.count < 4 ? [.medium, .large] : [.large])
                    .presentationDragIndicator(.hidden)
                #else
                modal
                #endif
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
        }
        .onAppear {
            if let showModalBinding, showModalBinding != showModal {
                showModal = showModalBinding
            }
            updateSelectedIndexes()
        }
        .onChange(of: data) {
            updateSelectedIndexes()
        }
        .onChange(of: selection) {
            updateSelectedIndexes()
        }
    }

    private func updateSelectedIndexes() {
        var remainingSelection = selection
        var indexes: [Int] = []

        for index in selectedIndexes where data.indices.contains(index) {
            let item = data[index]
            if let matchIndex = remainingSelection.firstIndex(of: item) {
                indexes.append(index)
                remainingSelection.remove(at: matchIndex)
            }
        }

        for (index, item) in data.enumerated() where !indexes.contains(index) {
            if let matchIndex = remainingSelection.firstIndex(of: item) {
                indexes.append(index)
                remainingSelection.remove(at: matchIndex)
            }
        }

        selectedIndexes = indexes.sorted()
    }

    private var modal: some View {
        NavigationStack {
            Layout(label) {
                if data.isEmpty, let contentUnavailable {
                    Section {
                        contentUnavailable
                    }
                    .sectionBackgroundStyle(.plain)
                } else {
                    Section {
                        ForEach(data.indices, id: \.self) { index in
                            let isSelected = selectedIndexes.contains(index)

                            Checkbox(isOn: Binding(
                                get: { isSelected },
                                set: { _ in
                                    if isSelected, let elementIndex = selectedIndexes.firstIndex(of: index) {
                                        selectedIndexes.remove(at: elementIndex)
                                    } else {
                                        selectedIndexes.append(index)
                                    }
                                    selection = selectedIndexes.compactMap { data[$0] }
                                }
                            ), label: {
                                content(data[index], isSelected)
                            })
                        }
                    }
                }
            }
            .listLayoutStyle(.insetGrouped)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(
                        "Close",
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
            .toolbarTitleDisplayMode(.inline)
        }
    }
}

public extension MultiSelect where ContentUnavailable == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data>,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data) -> Selection,
        @ViewBuilder actions: @escaping () -> Actions
    ) {
        self.label = label
        self.data = data
        self.content = content
        self.selectionView = selectionView
        self.actions = Group { actions() }
        contentUnavailable = nil
        _showModalBinding = activeModal
        _selection = selection
    }
}

public extension MultiSelect where Actions == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data>,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data) -> Selection,
        @ViewBuilder contentUnavailable: () -> ContentUnavailable
    ) {
        self.label = label
        self.data = data
        self.content = content
        self.selectionView = selectionView
        actions = nil
        self.contentUnavailable = contentUnavailable()
        _showModalBinding = activeModal
        _selection = selection
    }
}

public extension MultiSelect where ContentUnavailable == Never, Actions == Never {
    init(
        _ label: String,
        _ data: Data,
        selection: Binding<Data>,
        activeModal: Binding<Bool?> = .constant(nil),
        @ViewBuilder content: @escaping (Data.Element, Bool) -> Content,
        @ViewBuilder selectionView: @escaping (Data) -> Selection
    ) {
        self.label = label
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
struct MultiSelectPreview: View {
    var items = ["One", "Two", "Three", "Four"]

    @State var selection = [""]

    var body: some View {
        VStack {
            MultiSelect("Select", items, selection: $selection) { _, _ in
                // Text(item)
            } selectionView: { _ in
                // Text(selected)
            }
        }

        .padding()
    }
}

#Preview {
    MultiSelectPreview()
}
