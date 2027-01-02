//
// Copyright © 2027 Alexander Romanov
// MultiSelectDemo.swift, created on 01.01.2027
//

import OversizeUI
import SwiftUI

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
struct MultiSelectDemo: View {
    private let items = ["Swift", "Kotlin", "Rust", "Go"]

    @State private var selection: [String] = []
    @State private var preselected = ["Swift", "Rust"]
    @State private var emptySelection: [String] = []

    var body: some View {
        DemoScreen("MultiSelect") {
            DemoSectionView("Multi select") {
                MultiSelect("Languages", items, selection: $selection) { item, _ in
                    Text(item)
                } selectionView: { selected in
                    Text(selected.joined(separator: ", "))
                }
                .accessibilityIdentifier("multiSelectField")
            }

            DemoSectionView("Label and message") {
                MultiSelect(
                    "Preselected",
                    items,
                    selection: $preselected,
                    message: preselected.isEmpty ? .error("Choose a language") : .helper("Choose any number")
                ) { item, _ in
                    Text(item)
                } selectionView: { selected in
                    Text(selected.joined(separator: ", "))
                }
                .fieldLabelPosition(.adjacent)
                .accessibilityIdentifier("preselectedField")
            }

            DemoSectionView("Picker") {
                NavigationLink("Open picker") {
                    MultiSelectPicker("Languages", items, selection: $preselected) { item, _ in
                        Text(item)
                    } actions: {
                        NavigationLink("Details") {
                            Text("Details")
                                .navigationTitle("Details")
                        }
                        .accessibilityIdentifier("pickerDetailsButton")
                    }
                    .selectPickerCloseButton(.hidden)
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("openPickerButton")
            }

            DemoSectionView("No options") {
                MultiSelect("Empty", [String](), selection: $emptySelection) { item, _ in
                    Text(item)
                } selectionView: { selected in
                    Text(selected.joined(separator: ", "))
                } contentUnavailable: {
                    Text("Nothing to choose from")
                }
                .accessibilityIdentifier("emptyMultiSelectField")
            }
        }
    }
}

@available(iOS 17.0, macOS 14.0, tvOS 17.0, watchOS 10.0, *)
#Preview {
    NavigationStack {
        MultiSelectDemo()
    }
}
