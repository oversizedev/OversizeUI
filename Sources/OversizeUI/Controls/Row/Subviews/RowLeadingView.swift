//
// Copyright © 2026 Alexander Romanov
// RowLeadingView.swift, created on 31.12.2026
//

import SwiftUI

struct RowLeadingView<Label: View>: View {
    @Environment(\.rowLeadingSize) private var leadingSize: CGFloat?

    private let label: Label
    private let hasSubtitle: Bool

    init(_ label: Label, hasSubtitle: Bool) {
        self.label = label
        self.hasSubtitle = hasSubtitle
    }

    var body: some View {
        if let image = label as? Image {
            image
                .resizable()
                .scaledToFill()
                .frame(width: leadingSize ?? defaultImageSize, height: leadingSize ?? defaultImageSize)
                .clipShape(.rect(cornerRadius: 4))
        } else if let leadingSize {
            label
                .iconSize(custom: leadingSize)
                .scaledToFill()
                .frame(width: leadingSize, height: leadingSize)
        } else {
            label
                .scaledToFill()
        }
    }

    private var defaultImageSize: CGFloat {
        #if os(macOS)
        hasSubtitle ? 40 : 20
        #else
        hasSubtitle ? 48 : 24
        #endif
    }
}

#Preview {
    HStack {
        RowLeadingView(Image.Base.calendar, hasSubtitle: true)

        RowLeadingView(Icon(Image.Base.calendar), hasSubtitle: true)
    }
    .rowLeadingSize(32)
    .padding()
}
