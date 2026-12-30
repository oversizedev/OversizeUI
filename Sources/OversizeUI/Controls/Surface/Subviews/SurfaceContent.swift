//
// Copyright © 2026 Alexander Romanov
// SurfaceContent.swift, created on 31.12.2026
//

import SwiftUI

public struct SurfaceContent<Content: View, Trailing: View>: View {
    private let title: String
    private let subtitle: String?
    private let content: Content
    private let trailing: Trailing

    init(
        _ title: String,
        subtitle: String?,
        @ViewBuilder content: () -> Content,
        @ViewBuilder trailing: () -> Trailing
    ) {
        self.title = title
        self.subtitle = subtitle
        self.content = content()
        self.trailing = trailing()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: .small) {
            HStack(spacing: .xSmall) {
                VStack(alignment: .leading, spacing: .xxxSmall) {
                    Text(title)
                        .headline(.semibold)
                        .onSurfacePrimary()
                        .accessibilityAddTraits(.isHeader)

                    if let subtitle, !subtitle.isEmpty {
                        Text(subtitle)
                            .subheadline()
                            .onSurfaceSecondary()
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                trailing
            }

            content
        }
        .multilineTextAlignment(.leading)
    }
}

#Preview {
    SurfaceContent("Storage", subtitle: "12 of 50 GB") {
        Text("Content")
    } trailing: {
        Image.Base.calendar.icon()
    }
    .padding()
}
