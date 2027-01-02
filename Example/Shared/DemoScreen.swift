//
// Copyright © 2026 Alexander Romanov
// DemoScreen.swift, created on 06.09.2026
//

import OversizeUI
import SwiftUI

struct DemoScreen<Content: View>: View {
    private let title: String
    @ViewBuilder private let content: Content

    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        Layout(title) {
            content
        }
        .listLayoutStyle(.insetGrouped)
        .sectionTitlePosition(.outside)
    }
}

enum DemoSectionStyle {
    case content
    case rows
    case cards
}

struct DemoSectionView<Content: View>: View {
    private let title: String
    private let style: DemoSectionStyle
    @ViewBuilder private let content: Content

    init(_ title: String, style: DemoSectionStyle = .content, @ViewBuilder content: () -> Content) {
        self.title = title
        self.style = style
        self.content = content()
    }

    var body: some View {
        switch style {
        case .content:
            Section(title) {
                stack
                    .demoContentMargins()
            }
        case .rows:
            Section(title) {
                content
            }
        case .cards:
            Section(title) {
                stack
                    .demoContentMargins()
            }
            .sectionBackgroundStyle(.plain)
        }
    }

    private var stack: some View {
        VStack(alignment: .leading, spacing: .xSmall) {
            content
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    func demoContentMargins() -> some View {
        modifier(DemoContentMarginsModifier())
    }
}

private struct DemoContentMarginsModifier: ViewModifier {
    @Environment(\.rowContentMargins) private var margins

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(margins)
    }
}

#Preview {
    NavigationStack {
        DemoScreen("Demo") {
            DemoSectionView("Content") {
                Text("Content")
            }

            DemoSectionView("Rows", style: .rows) {
                Row("Row")
            }

            DemoSectionView("Cards", style: .cards) {
                Surface {
                    Text("Card")
                }
            }
        }
    }
}
