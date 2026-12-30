//
// Copyright © 2021 Alexander Romanov
// FieldButtonStyle.swift, created on 21.02.2023
//

import SwiftUI

public struct FieldButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Self.Configuration) -> some View {
        VStack(alignment: .leading) {
            configuration.label
                .headline(.medium)
                .hLeading()
        }
        .padding()
        .background {
            FieldBackground(
                fill: configuration.isPressed ? .surfaceTertiary : .surfaceSecondary,
                idleBorder: .surfaceSecondary
            )
        }
        .contentShape(Rectangle())
    }
}

public extension ButtonStyle where Self == FieldButtonStyle {
    static var field: FieldButtonStyle {
        FieldButtonStyle()
    }
}
