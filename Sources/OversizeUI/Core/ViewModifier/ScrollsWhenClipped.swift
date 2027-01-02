//
// Copyright © 2027 Alexander Romanov
// ScrollsWhenClipped.swift, created on 02.01.2027
//

import SwiftUI

private struct ScrollsWhenClipped: ViewModifier {
    func body(content: Content) -> some View {
        ViewThatFits(in: .vertical) {
            content

            ScrollView {
                content
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

extension View {
    func scrollsWhenClipped() -> some View {
        modifier(ScrollsWhenClipped())
    }
}
