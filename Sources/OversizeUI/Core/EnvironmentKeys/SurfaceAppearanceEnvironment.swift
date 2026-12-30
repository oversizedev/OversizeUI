//
// Copyright © 2026 Alexander Romanov
// SurfaceAppearanceEnvironment.swift, created on 31.12.2026
//

import SwiftUI

public extension EnvironmentValues {
    @Entry var surfaceBackgroundColor: Color?
    @Entry var surfaceBorderColor: Color?
    @Entry var surfaceBorderWidth: CGFloat?
    @Entry var isSurfaceClipped: Bool = false
}

public extension View {
    func surfaceBackgroundColor(_ color: Color?) -> some View {
        environment(\.surfaceBackgroundColor, color)
    }

    func surfaceBorderColor(_ color: Color? = Color.border) -> some View {
        environment(\.surfaceBorderColor, color)
    }

    func surfaceBorderWidth(_ width: CGFloat) -> some View {
        environment(\.surfaceBorderWidth, width)
    }

    func surfaceClip(_ isClipped: Bool = true) -> some View {
        environment(\.isSurfaceClipped, isClipped)
    }
}
