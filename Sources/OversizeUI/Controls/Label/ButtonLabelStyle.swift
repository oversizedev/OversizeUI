//
// Copyright © 2026 Alexander Romanov
// ButtonLabelStyle.swift, created on 31.12.2026
//

import SwiftUI

public struct ButtonLabelStyle: LabelStyle {
    #if !os(tvOS)
    @Environment(\.controlSize) private var controlSize: ControlSize
    #endif

    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: .xxSmall) {
            configuration.icon
                .iconSize(iconSize)

            configuration.title
        }
    }

    private var iconSize: IconSizes {
        #if os(tvOS)
        .medium
        #else
        switch controlSize {
        case .mini, .small:
            .small
        default:
            .medium
        }
        #endif
    }
}

public extension LabelStyle where Self == ButtonLabelStyle {
    static var button: ButtonLabelStyle {
        ButtonLabelStyle()
    }
}

#Preview {
    Button {} label: {
        Label {
            Text("Search")
        } icon: {
            Icon(Image.Base.search)
                .iconColor(.onPrimary)
        }
    }
    .buttonStyle(.primary)
    .labelStyle(.button)
    .accent()
    .padding()
}
