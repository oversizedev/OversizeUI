//
// Copyright © 2027 Alexander Romanov
// SelectOptionMargins.swift, created on 02.01.2027
//

import SwiftUI

private struct SelectOptionMargins: ViewModifier {
    @Environment(\.rowContentMargins) private var margins: SwiftUI.EdgeInsets

    let includesLeading: Bool

    func body(content: Content) -> some View {
        content
            .rowContentMargins(.zero)
            .padding(labelMargins)
    }

    private var labelMargins: SwiftUI.EdgeInsets {
        var insets = margins
        if !includesLeading {
            insets.leading = .zero
        }
        return insets
    }
}

extension View {
    func selectOptionMargins(includesLeading: Bool = true) -> some View {
        modifier(SelectOptionMargins(includesLeading: includesLeading))
    }
}
