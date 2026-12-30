//
// Copyright © 2026 Alexander Romanov
// ButtonWidthEnvironment.swift, created on 31.12.2026
//

import SwiftUI

public enum ButtonWidth: Sendable {
    case fit
    case fill
}

public extension EnvironmentValues {
    @Entry var buttonWidth: ButtonWidth?
}

public extension View {
    func buttonWidth(_ width: ButtonWidth?) -> some View {
        environment(\.buttonWidth, width)
    }
}
