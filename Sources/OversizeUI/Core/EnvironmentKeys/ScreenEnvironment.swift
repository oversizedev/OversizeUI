//
// Copyright © 2021 Alexander Romanov
// ScreenEnvironment.swift, created on 26.02.2022
//

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif
#if canImport(AppKit)
import AppKit
#endif

public extension EnvironmentValues {
    @Entry var safeAreaInsets: SwiftUI.EdgeInsets = {
        #if os(iOS) || os(tvOS)
        return MainActor.assumeIsolated {
            let window = UIApplication.shared.connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .filter { $0.activationState == .foregroundActive }
                .flatMap { $0.windows }
                .first(where: { $0.isKeyWindow })
                ?? UIApplication.shared.connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .flatMap { $0.windows }
                .first

            let safeArea = window?.safeAreaInsets ?? .zero
            return SwiftUI.EdgeInsets(
                top: safeArea.top,
                leading: safeArea.left,
                bottom: safeArea.bottom,
                trailing: safeArea.right
            )
        }
        #elseif os(macOS)
        return MainActor.assumeIsolated {
            let safeArea = NSApp?.keyWindow?.contentView?.safeAreaInsets ?? NSEdgeInsets()
            return SwiftUI.EdgeInsets(
                top: safeArea.top,
                leading: safeArea.left,
                bottom: safeArea.bottom,
                trailing: safeArea.right
            )
        }
        #else
        return SwiftUI.EdgeInsets()
        #endif
    }()
}
