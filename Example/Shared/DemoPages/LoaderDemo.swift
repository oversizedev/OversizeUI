//
// Copyright © 2026 Alexander Romanov
// LoaderDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct LoaderDemo: View {
    @State private var isLoading = true
    @State private var saveCount = 0

    var body: some View {
        DemoScreen("Loader") {
            #if !os(watchOS)
            DemoSectionView("Spinner") {
                LoaderOverlayView(isLoading: .constant(true))
                    .frame(height: 120)
            }

            DemoSectionView("With text") {
                LoaderOverlayView(showText: true, text: "Loading…", isLoading: .constant(true))
                    .frame(height: 120)
            }
            #endif

            DemoSectionView("Loading modifier") {
                Button("Save") {
                    saveCount += 1
                }
                .buttonStyle(.primary)
                .loading(isLoading)
                .accessibilityIdentifier("loadingButton")

                Text("Saved \(saveCount) times")
                    .accessibilityIdentifier("saveCount")

                Button("Toggle loading") {
                    isLoading.toggle()
                }
                .buttonStyle(.tertiary)
                .accessibilityIdentifier("toggleLoadingButton")
            }
        }
    }
}

#Preview {
    NavigationStack {
        LoaderDemo()
    }
}
