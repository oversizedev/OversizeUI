//
// Copyright © 2026 Alexander Romanov
// HUDDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct HUDDemo: View {
    @State private var isPresented = false
    @State private var presentationDate: Date?
    @State private var visibleSeconds = 0

    var body: some View {
        DemoScreen("HUD") {
            DemoSectionView("HUD") {
                Button("Show HUD") {
                    isPresented = true
                }
                .buttonStyle(.primary)
                .accessibilityIdentifier("showHUDButton")

                Button("Hide HUD") {
                    isPresented = false
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("hideHUDButton")

                Text("Visible for \(visibleSeconds) s")
                    .accessibilityIdentifier("visibleSeconds")

                HUD("Copied", autoHide: false, isPresented: .constant(true)) {
                    Icon(Image.Base.check)
                }
            }
        }
        .hud("Copied to clipboard", isPresented: $isPresented)
        .onChange(of: isPresented) { _, newValue in
            if newValue {
                presentationDate = .now
            } else if let presentationDate {
                visibleSeconds = Int(Date.now.timeIntervalSince(presentationDate).rounded())
            }
        }
    }
}

#Preview {
    NavigationStack {
        HUDDemo()
    }
}
