//
// Copyright © 2026 Alexander Romanov
// SnackbarDemo.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct SnackbarDemo: View {
    @State private var isPresented = true

    var body: some View {
        DemoScreen("Snackbar") {
            DemoSectionView("Snackbar", style: .cards) {
                Snackbar("Changes saved", isPresented: .constant(true))

                Snackbar(isPresented: .constant(true)) {
                    Text("With an action")
                } actions: {
                    Button("Undo") {}
                }
            }

            DemoSectionView("Toggle", style: .cards) {
                Button("Toggle snackbar") {
                    isPresented.toggle()
                }
                .buttonStyle(.primary)
                .accessibilityIdentifier("toggleSnackbarButton")

                Snackbar("Visible", isPresented: $isPresented)
            }
        }
    }
}

#Preview {
    NavigationStack {
        SnackbarDemo()
    }
}
