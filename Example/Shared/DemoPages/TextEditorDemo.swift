//
// Copyright © 2027 Alexander Romanov
// TextEditorDemo.swift, created on 01.01.2027
//

import OversizeUI
import SwiftUI

#if os(iOS) || os(macOS)
struct TextEditorDemo: View {
    @State private var notes = ""
    @State private var comment = ""
    @State private var review = ""
    @State private var top = ""
    @State private var bottom = ""

    var body: some View {
        DemoScreen("TextEditor") {
            DemoSectionView("Default") {
                TextEditor(text: $notes)
                    .textEditorPlaceholder("Notes", text: $notes)
                    .accessibilityIdentifier("notesEditor")
            }

            DemoSectionView("Label position") {
                TextEditor(text: $comment)
                    .textEditorPlaceholder("Comment", text: $comment)
                    .fieldLabelPosition(.adjacent)
                    .accessibilityIdentifier("commentEditor")

                TextEditor(text: $review)
                    .textEditorPlaceholder("Review", text: $review)
                    .fieldLabelPosition(.overInput)
                    .accessibilityIdentifier("reviewEditor")
            }

            DemoSectionView("Field position") {
                VStack(spacing: .xxxSmall) {
                    TextEditor(text: $top)
                        .textEditorPlaceholder("Top", text: $top)
                        .fieldPosition(.top)

                    TextEditor(text: $bottom)
                        .textEditorPlaceholder("Bottom", text: $bottom)
                        .fieldPosition(.bottom)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        TextEditorDemo()
    }
}
#endif
