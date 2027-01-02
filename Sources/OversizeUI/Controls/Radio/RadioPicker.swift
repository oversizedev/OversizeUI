//
// Copyright © 2021 Alexander Romanov
// RadioPicker.swift, created on 07.02.2023
//

import SwiftUI

public struct RadioPicker<Element: Equatable, Content: View>: View {
    public typealias Data = [Element]
    @Binding private var selection: Data.Element
    private let data: Data
    private var defaultSelection: Bool
    private let alignment: RadioAlignment
    private let verticalAlignment: VerticalAlignment
    private let content: (Data.Element) -> Content

    public init(
        _ data: Data,
        selection: Binding<Data.Element>,
        defaultSelection: Bool = true,
        alignment: RadioAlignment = .trailing,
        verticalAlignment: VerticalAlignment = .center,
        @ViewBuilder content: @escaping (Data.Element) -> Content
    ) {
        self.data = data
        _selection = selection
        self.defaultSelection = defaultSelection
        self.alignment = alignment
        self.verticalAlignment = verticalAlignment
        self.content = content
    }

    public var body: some View {
        VStack(spacing: 24) {
            ForEach(data.indices, id: \.self) { index in
                Radio(isOn: index == selectedIndex, alignment: alignment, verticalAlignment: verticalAlignment) {
                    selection = data[index]
                } label: {
                    content(data[index])
                }
            }
        }
    }

    private var selectedIndex: Data.Index? {
        if let index = data.firstIndex(of: selection) {
            index
        } else if defaultSelection {
            data.indices.first
        } else {
            nil
        }
    }
}

/*
 struct RadioPicker_LibraryContent: LibraryContentProvider {
     var views: [LibraryItem] {
         LibraryItem(
             RadioPicker(["One", "Two"], selection: .constant("One")) { item in
                 Text(item)
             },
             title: "Radio Picker", category: .control
         )
     }
 }
 */

private struct RadioPickerPreview: View {
    var data = ["One", "Two", "Three", "Four"]
    @State var selection = ""
    var body: some View {
        VStack {
            RadioPicker(data, selection: $selection) { item in
                Text(item)
            }
            .onChange(of: selection) { selectedItem in
                print(selectedItem)
            }
        }
        .padding()
        .background(Color.backgroundSecondary)
    }
}

#Preview("Light") {
    RadioPickerPreview()
}

#Preview("Dark") {
    RadioPickerPreview()
        .colorScheme(.dark)
}
