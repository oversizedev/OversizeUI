//
// Copyright © 2026 Alexander Romanov
// ListRowDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct ListRowDemo: View {
    @State private var isOn = true

    var body: some View {
        ListLayout("ListRow") {
            ListSection("Basic") {
                ListRow("Title only")

                ListRow("Title", subtitle: "With subtitle")
            }

            ListSection("Leading and trailing") {
                ListRow("With icon", leading: {
                    Image.Base.setting.icon()
                })

                ListRow("With toggle", leading: {
                    Image.Base.notification.icon()
                }, trailing: {
                    Toggle("", isOn: $isOn)
                        .labelsHidden()
                        .accessibilityIdentifier("listRowToggle")
                })
            }

            ListSection("Leading size") {
                ListRow("Image", subtitle: "32 pt", leading: {
                    Image.Base.calendar
                })
                .rowLeadingSize(32)

                ListRow("Long title that takes more than one line in the list", subtitle: "24 pt", leading: {
                    Image.Base.calendar.icon()
                })
            }

            ListSection("Buttons") {
                ListButton("List button") {}
            }
        }
        .listLayoutStyle(.insetGrouped)
    }
}

#Preview {
    NavigationStack {
        ListRowDemo()
    }
}
