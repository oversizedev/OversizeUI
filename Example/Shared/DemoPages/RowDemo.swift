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
        DemoScreen("Row") {
            DemoSectionView("Basic", style: .rows) {
                Row("Title only")

                Row("Title", subtitle: "With a supporting subtitle")
            }

            DemoSectionView("Leading and trailing", style: .rows) {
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

            DemoSectionView("Leading size", style: .rows) {
                Row("Image", subtitle: "32 pt") {
                    Image.Base.calendar
                }
                .rowLeadingSize(32)

                Row("Icon", subtitle: "32 pt") {
                    Icon(Image.Base.calendar)
                }
                .rowLeadingSize(32)
            }

            DemoSectionView("Clear button", style: .rows) {
                Row("Filter", subtitle: filter) {
                    filter = "Opened"
                }
                .rowClearButton {
                    filter = "Cleared"
                }
                .accessibilityIdentifier("clearableRow")
            }

            DemoSectionView("Loading and premium", style: .rows) {
                Row("Loading")
                    .loading(true)

                Row("Premium") {}
                    .premium()
            }

            DemoSectionView("Navigatable", style: .rows) {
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
