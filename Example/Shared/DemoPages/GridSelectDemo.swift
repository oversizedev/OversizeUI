//
// Copyright © 2021 Alexander Romanov
// GridSelectDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct GridSelectDemo: View {
    @State private var items = ["Swift", "SwiftUI", "Xcode", "iOS"]
    @State private var defaultSelection = "Swift"
    @State private var selectionOnly = "Swift"
    @State private var equalSelection = "Same"

    var body: some View {
        DemoScreen("GridSelect") {
            DemoSectionView("Default") {
                GridSelect(items, selection: $defaultSelection) { item, _ in
                    VStack(spacing: .xxSmall) {
                        Icon(Image.Base.category)

                        Text(item)
                    }
                    .padding()
                }
                .accessibilityIdentifier("defaultGridSelect")

                Button("Select iOS") {
                    defaultSelection = "iOS"
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("selectIOSButton")

                Button("Add option") {
                    items.append("Option \(items.count + 1)")
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("addOptionButton")
            }

            DemoSectionView("Selection only") {
                GridSelect(items, selection: $selectionOnly) { item, _ in
                    VStack(spacing: .xxSmall) {
                        Icon(Image.Base.star)

                        Text(item)
                    }
                    .padding()
                }
                .gridSelectStyle(SelectionOnlyGridSelectStyle())
            }

            DemoSectionView("Equal items") {
                GridSelect(["Same", "Same"], selection: $equalSelection) { item, _ in
                    Text(item)
                        .padding(.large)
                }
            }

            DemoSectionView("Icons") {
                GridSelect(items, selection: $selectionOnly) { item, _ in
                    Text(item)
                        .padding(.large)
                }
                .gridSelectStyle(.default(selected: .graySurface, icon: .checkbox()))

                GridSelect(items, selection: $selectionOnly) { item, _ in
                    Text(item)
                        .padding(.large)
                }
                .gridSelectStyle(.default(selected: .accentSurface, icon: .radio()))
            }
        }
    }
}

#Preview {
    NavigationStack {
        GridSelectDemo()
    }
}
