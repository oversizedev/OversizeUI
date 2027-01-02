//
// Copyright © 2021 Alexander Romanov
// ColorSelectorDemo.swift, created on 27.11.2022
//

import OversizeUI
import SwiftUI

#if !os(watchOS) && !os(tvOS)
struct ColorSelectorDemo: View {
    @State private var horizontalColor: Color = .red
    @State private var gridColor: Color = .blue

    var body: some View {
        DemoScreen("ColorSelector") {
            DemoSectionView("Horizontal") {
                ColorSelector(selection: $horizontalColor)
                    .colorSelectorStyle(HorizontalColorSelectorStyle())
            }

            DemoSectionView("Grid") {
                ColorSelector(selection: $gridColor, colors: [.red, .green, .blue])
                    .colorSelectorStyle(GridColorSelectorStyle())
                    .accessibilityElement(children: .contain)
                    .accessibilityIdentifier("gridColorSelector")
            }
        }
    }
}

#Preview {
    NavigationStack {
        ColorSelectorDemo()
    }
}
#endif
