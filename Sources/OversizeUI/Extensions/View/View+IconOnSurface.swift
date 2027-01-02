//
// Copyright © 2021 Alexander Romanov
// ViewIconOnSurface.swift, created on 14.02.2023.
//

import SwiftUI

public extension View {
    func iconOnSurface(_ surfaceStyle: SurfaceStyle = .secondary, surfaceColor: Color? = nil) -> some View {
        Surface {
            self.foregroundColor(Color.onSurfacePrimary)
        }
        .surfaceBackgroundColor(surfaceColor)
        .surfaceStyle(surfaceStyle)
        .surfaceContentMargins(.xxSmall)
        .surfaceRadius(.xSmall)
    }

    @available(*, deprecated, renamed: "iconOnSurface(_:surfaceColor:)")
    func iconOnSurface(_ surfaceStyle: SurfaceStyle = .secondary, surfaceSolor: Color?) -> some View {
        iconOnSurface(surfaceStyle, surfaceColor: surfaceSolor)
    }
}
