//
// Copyright © 2027 Alexander Romanov
// SelectOptionMargins.swift, created on 02.01.2027
//

import SwiftUI

private struct SelectOptionMargins: ViewModifier {
    @Environment(\.rowContentMargins) private var margins: SwiftUI.EdgeInsets

    func body(content: Content) -> some View {
        content
            .rowContentMargins(.zero)
            .padding(margins)
    }
}

extension View {
    func selectOptionMargins() -> some View {
        modifier(SelectOptionMargins())
    }
}
