//
// Copyright © 2027 Alexander Romanov
// ColorAccessibilityName.swift, created on 01.01.2027
//

import SwiftUI

#if os(iOS) || os(macOS) || os(visionOS)
extension Color {
    var accessibilityName: String {
        #if os(macOS)
        NSColor(self).accessibilityName
        #else
        UIColor(self).accessibilityName
        #endif
    }
}
#endif
