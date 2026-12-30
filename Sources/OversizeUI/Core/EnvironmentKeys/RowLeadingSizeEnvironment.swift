//
// Copyright © 2026 Alexander Romanov
// RowLeadingSizeEnvironment.swift, created on 31.12.2026
//

import SwiftUI

public extension EnvironmentValues {
    @Entry var rowLeadingSize: CGFloat?
}

public extension View {
    func rowLeadingSize(_ size: CGFloat?) -> some View {
        environment(\.rowLeadingSize, size)
    }
}
