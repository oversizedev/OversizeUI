//
// Copyright © 2021 Alexander Romanov
// RowDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

struct RowDemo: View {
    @State private var isOn = true
    @State private var filter = "Active"

    var body: some View {
        DemoScreen {
            DemoSectionView("Basic") {
                Row("Title only")

                Row("Title", subtitle: "With a supporting subtitle")
            }

            DemoSectionView("Leading and trailing") {
                Row("With leading icon") {
                    Icon(Image.Base.setting)
                }

                Row("With toggle") {
                    Icon(Image.Base.notification)
                } trailing: {
                    Toggle("", isOn: $isOn)
                        .labelsHidden()
                        .accessibilityIdentifier("rowToggle")
                }
            }

            DemoSectionView("Leading size") {
                Row("Image", subtitle: "32 pt") {
                    Image.Base.calendar
                }
                .rowLeadingSize(32)

                Row("Icon", subtitle: "32 pt") {
                    Icon(Image.Base.calendar)
                }
                .rowLeadingSize(32)
            }

            DemoSectionView("Clear button") {
                Row("Filter", subtitle: filter) {
                    filter = "Opened"
                }
                .rowClearButton {
                    filter = "Cleared"
                }
                .accessibilityIdentifier("clearableRow")
            }

            DemoSectionView("Loading and premium") {
                Row("Loading")
                    .loading(true)

                Row("Premium") {}
                    .premium()
            }

            DemoSectionView("Navigatable") {
                Row("Tappable row", subtitle: "Shows a chevron") {}
                    .navigatable()
            }
        }
    }
}

#Preview {
    NavigationStack {
        RowDemo()
    }
}
