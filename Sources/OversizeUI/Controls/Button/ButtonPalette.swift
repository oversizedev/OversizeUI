//
// Copyright © 2026 Alexander Romanov
// ButtonPalette.swift, created on 31.12.2026
//

import SwiftUI

struct ButtonPalette {
    let type: ButtonType
    let role: ButtonRole?
    let isAccent: Bool

    var background: Color {
        switch type {
        case .primary:
            switch role {
            case .some(.destructive): Color.error
            case .some(.cancel): Color.accent
            default:
                if isAccent {
                    Color.accent
                } else {
                    Color.primary
                }
            }
        case .secondary:
            Color.surfacePrimary
        case .tertiary:
            Color.surfaceSecondary
        case .quaternary:
            Color.clear
        }
    }

    var foreground: Color {
        switch type {
        case .primary:
            switch role {
            case .some(.destructive), .some(.cancel): Color.onPrimary
            default:
                if isAccent {
                    Color.onPrimary
                } else {
                    Color.backgroundPrimary
                }
            }
        case .secondary, .quaternary:
            switch role {
            case .some(.destructive): Color.error
            case .some(.cancel): Color.accent
            default:
                if isAccent {
                    Color.accent
                } else {
                    Color.onSurfacePrimary
                }
            }
        case .tertiary:
            switch role {
            case .some(.destructive): Color.error
            case .some(.cancel): Color.onSurfacePrimary
            default:
                if isAccent {
                    Color.accent
                } else {
                    Color.onSurfacePrimary
                }
            }
        }
    }
}
