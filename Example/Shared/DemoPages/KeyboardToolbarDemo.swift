//
// Copyright © 2027 Alexander Romanov
// KeyboardToolbarDemo.swift, created on 01.01.2027
//

import OversizeUI
import SwiftUI

#if os(iOS) || os(macOS)
struct KeyboardToolbarDemo: View {
    @State private var text = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        DemoScreen("KeyboardToolbar") {
            DemoSectionView("Keyboard toolbar") {
                InputField("Message", text: $text)
                    .focused($isFocused)
                    .accessibilityIdentifier("messageField")
            }
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                KeyboardToolbar {
                    Button("Clear") {
                        text = ""
                    }
                    .accessibilityIdentifier("clearButton")
                } doneAction: {
                    isFocused = false
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        KeyboardToolbarDemo()
    }
}
#endif
