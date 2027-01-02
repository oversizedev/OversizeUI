//
// Copyright © 2027 Alexander Romanov
// SelectPickerCloseButtonEnvironment.swift, created on 02.01.2027
//

import SwiftUI

public extension EnvironmentValues {
    @Entry var selectPickerCloseButton: Visibility = .automatic
}

public extension View {
    func selectPickerCloseButton(_ visibility: Visibility) -> some View {
        environment(\.selectPickerCloseButton, visibility)
    }
}
