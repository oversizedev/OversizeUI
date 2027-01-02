//
// Copyright © 2021 Alexander Romanov
// SegmentedControlDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct SegmentedControlDemo: View {
    private let items = ["One", "Two", "Three", "Four long"]

    private let longItems = ["Every single day", "Once in two weeks", "At the end of the month"]

    @State private var selection = "One"
    @State private var longSelection = "Every single day"
    @State private var priority: Int?

    var body: some View {
        DemoScreen("SegmentedControl") {
            DemoSectionView("Default") {
                SegmentedControl(items, selection: $selection) { item in
                    Text(item)
                }
                .accessibilityIdentifier("defaultSegmentedControl")

                Button("Select three") {
                    selection = "Three"
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("selectThreeButton")
            }

            DemoSectionView("Label and message") {
                SegmentedControl(
                    "Priority",
                    selection: $priority,
                    message: priority == nil ? .error("Choose a priority") : .helper("You can change it later")
                ) {
                    Text("Low").tag(0)
                    Text("High").tag(1)
                }
            }

            DemoSectionView("Plain") {
                SegmentedControl(items, selection: $selection) { item in
                    Text(item)
                }
                .segmentedControlStyle(.plain)
                .segmentedControlSelection(.gray)

                SegmentedControl(items, selection: $selection) { item in
                    Text(item)
                }
                .segmentedControlStyle(.plain)
                .segmentedControlSelection(.accent)
                .segmentedControlLayout(.leading)
            }

            DemoSectionView("Island") {
                SegmentedControl(items, selection: $selection) { item in
                    Text(item)
                }
                .segmentedControlStyle(.island)
                .segmentedControlSelection(.accent)
                .segmentedControlLayout(.scroll)
            }

            DemoSectionView("Icon and subtitle") {
                SegmentedControl(items, selection: $selection) { item in
                    VStack(spacing: .xxxSmall) {
                        Icon(Image.Base.category)
                            .padding(.xxSmall)

                        Text(item)

                        Text("Subtitle")
                            .subheadline()
                            .onSurfaceSecondary()
                    }
                }
                .segmentedControlStyle(.plain)
            }

            DemoSectionView("Combinations") {
                ForEach(SegmentedControlStyle.allCases, id: \.self) { style in
                    ForEach(SegmentedControlSelectionStyle.allCases, id: \.self) { selectionStyle in
                        SegmentedControl(["One", "Two", "Three"], selection: $selection) { item in
                            Text(item)
                        }
                        .segmentedControlStyle(style)
                        .segmentedControlSelection(selectionStyle)
                    }
                }
            }

            DemoSectionView("Long titles") {
                SegmentedControl(longItems, selection: $longSelection) { item in
                    Text(item)
                }

                SegmentedControl(longItems, selection: $longSelection) { item in
                    Text(item)
                }
                .segmentedControlStyle(.plain)
                .segmentedControlSelection(.accent)
                .segmentedControlLayout(.scroll)
            }

            DemoSectionView("Radius") {
                SegmentedControl(items, selection: $selection) { item in
                    Text(item)
                }
                .controlRadius(.large)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SegmentedControlDemo()
    }
}
