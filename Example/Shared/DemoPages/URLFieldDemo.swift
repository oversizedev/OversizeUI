//
// Copyright © 2026 Alexander Romanov
// URLFieldDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

#if os(iOS) || os(macOS)
@available(iOS 15.0, macOS 14.0, *)
struct URLFieldDemo: View {
    @State private var url: URL?

    var body: some View {
        DemoScreen("URLField") {
            DemoSectionView("URL field") {
                URLField("Website", url: $url, prompt: "https://example.com")
                    .fieldLabelPosition(.overInput)
                    .accessibilityIdentifier("urlField")

                Text(url?.absoluteString ?? "No URL")
                    .accessibilityIdentifier("urlValue")

                Button("Fill") {
                    url = URL(string: "https://oversize.design")
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("fillURLButton")

                Button("Reset") {
                    url = nil
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("resetURLButton")
            }
        }
    }
}

@available(iOS 15.0, macOS 14.0, *)
#Preview {
    NavigationStack {
        URLFieldDemo()
    }
}
#endif
